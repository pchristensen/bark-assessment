require 'rails_helper'

RSpec.describe "Notes", type: :request do
  context "when authenticated" do
    let(:user) { create(:user) }

    describe "GET /index" do
      # This has to be explicitly created with `let!` since notes isn't referenced in the test
      let!(:notes) { create_list(:note, 3, user:) }

      it "returns all notes" do
        get notes_path, headers: { "Authorization" => user.api_key }
        expect(response).to have_http_status(:success)
        json_response = JSON.parse(response.body)
        expect(json_response.size).to eq(3)
      end

      context "auth scoping" do
        let(:other_user) { create(:user) }
        let!(:other_user_note) { create(:note, user: other_user) }

        it "only returns notes for the authenticated user" do
          get notes_path, headers: { "Authorization" => user.api_key }
          expect(response).to have_http_status(:success)
          json_response = JSON.parse(response.body)
          expect(json_response.size).to eq(3)
        end

        it "does not return notes for other users" do
          get notes_path, headers: { "Authorization" => user.api_key }
          expect(response).to have_http_status(:success)
          json_response = JSON.parse(response.body)
          expect(json_response.size).to eq(3)
          expect(json_response.map { |note| note["id"] }).not_to include(other_user_note.id)
        end
      end
    end

    describe "GET /recent" do
      let!(:recent_notes) { create_list(:note, 3, user:, created_at: 1.day.ago) }
      let!(:old_notes) { create_list(:note, 3, user:, created_at: 8.days.ago) }

      it "returns recent notes" do
        get recent_notes_path, headers: { "Authorization" => user.api_key }
        expect(response).to have_http_status(:success)
        json_response = JSON.parse(response.body)
        expect(json_response.size).to eq(3)
        expect(json_response.map { |note| note["id"] }).to include(*recent_notes.map(&:id))
        expect(json_response.map { |note| note["id"] }).not_to include(*old_notes.map(&:id))
      end
    end

    describe "GET /search_by_tag" do
      let!(:notes_with_tag) { create_list(:note, 3, user:, tags: [ "test" ]) }
      let!(:notes_without_tag) { create_list(:note, 3, user:, tags: [ "other" ]) }

      it "returns notes with the given tag" do
        get search_by_tag_notes_path, params: { tag: "test" }, headers: { "Authorization" => user.api_key }
        expect(response).to have_http_status(:success)
        json_response = JSON.parse(response.body)
        expect(json_response.size).to eq(3)
        expect(json_response.map { |note| note["id"] }).to include(*notes_with_tag.map(&:id))
        expect(json_response.map { |note| note["id"] }).not_to include(*notes_without_tag.map(&:id))
      end
    end

    describe "GET /show" do
      let(:note) { create(:note, user:) }

      it "returns a single note" do
        get note_path(note), headers: { "Authorization" => user.api_key }
        expect(response).to have_http_status(:success)
        json_response = JSON.parse(response.body)
        expect(json_response["id"]).to eq(note.id)
      end
    end

    describe "POST /notes" do
      let(:note_params) do
        {
          note: {
            title: "Test Note",
            body: "This is a test note body",
            tags: [ "test", "example" ]
          }
        }
      end

      it "creates a new note" do
        expect {
          post notes_path, params: note_params, headers: { "Authorization" => user.api_key }
        }.to change(Note, :count).by(1)

        expect(response).to have_http_status(:success)
        json_response = JSON.parse(response.body)
        expect(json_response["title"]).to eq("Test Note")
        expect(json_response["body"]).to eq("This is a test note body")
        expect(json_response["tags"]).to eq([ "test", "example" ])
        expect(json_response["user_id"]).to eq(user.id)
      end
    end

    describe "PUT /notes/:id" do
      let(:note) { create(:note, user:) }
      let(:note_params) do
        {
          note: {
            title: "Updated Note",
            body: "This is an updated note body",
            tags: [ "updated", "example" ]
          }
        }
      end

      it "updates a note" do
        put note_path(note), params: note_params, headers: { "Authorization" => user.api_key }
        expect(response).to have_http_status(:success)
        json_response = JSON.parse(response.body)
        expect(json_response["title"]).to eq("Updated Note")
        expect(json_response["body"]).to eq("This is an updated note body")
        expect(json_response["tags"]).to eq([ "updated", "example" ])
      end
    end

    describe "DELETE /notes/:id" do
      let(:note) { create(:note, user:) }

      it "deletes a note" do
        delete note_path(note), headers: { "Authorization" => user.api_key }
        expect(response).to have_http_status(:success)
        expect(Note.count).to eq(0)
      end
    end
  end

  context "when not authenticated" do
    describe "GET /index" do
      it "returns an unauthorized error" do
        get notes_path
        expect(response).to have_http_status(:unauthorized)
      end
    end

    describe "GET /show" do
      let(:note) { create(:note) }
      it "returns an unauthorized error" do
        get note_path(note)
        expect(response).to have_http_status(:unauthorized)
      end
    end

    describe "POST /notes" do
      let(:note_params) do
        {
          note: {
            title: "Updated Note",
            body: "This is an updated note body",
            tags: [ "updated", "example" ]
          }
        }
      end

      it "returns an unauthorized error" do
        post notes_path, params: note_params
        expect(response).to have_http_status(:unauthorized)
      end
    end

    describe "PUT /notes/:id" do
      let(:note) { create(:note) }
      let(:note_params) do
        {
          note: {
            title: "Updated Note",
            body: "This is an updated note body",
            tags: [ "updated", "example" ]
          }
        }
      end

      it "returns an unauthorized error" do
        put note_path(note), params: note_params
        expect(response).to have_http_status(:unauthorized)
      end
    end

    describe "DELETE /notes/:id" do
      let(:note) { create(:note) }
      it "returns an unauthorized error" do
        delete note_path(note)
        expect(response).to have_http_status(:unauthorized)
      end
    end
  end
end
