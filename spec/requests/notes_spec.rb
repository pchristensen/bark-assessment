require 'rails_helper'

RSpec.describe "Notes", type: :request do
  describe "GET /index" do
    # This has to be explicitly created with `let!` since notes isn't referenced in the test
    let!(:notes) { create_list(:note, 3) }

    it "returns all notes" do
      get notes_path
      expect(response).to have_http_status(:success)
      json_response = JSON.parse(response.body)
      expect(json_response.size).to eq(3)
    end
  end

  describe "GET /show" do
    let(:note) { create(:note) }

    it "returns a single note" do
      get note_path(note)
      expect(response).to have_http_status(:success)
      json_response = JSON.parse(response.body)
      expect(json_response["id"]).to eq(note.id)
    end
  end

  describe "POST /notes" do
    let(:user) { create(:user) }
    let(:note_params) do
      {
        note: {
          title: "Test Note",
          body: "This is a test note body",
          tags: [ "test", "example" ],
          user_id: user.id
        }
      }
    end

    it "creates a new note" do
      expect {
        post notes_path, params: note_params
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
    let(:note) { create(:note) }
    let(:note_params) do
      {
        note: {
          title: "Updated Note",
          body: "This is an updated note body",
          tags: [ "updated", "example" ],
          user_id: note.user_id
        }
      }
    end

    it "updates a note" do
      put note_path(note), params: note_params
      expect(response).to have_http_status(:success)
      json_response = JSON.parse(response.body)
      expect(json_response["title"]).to eq("Updated Note")
      expect(json_response["body"]).to eq("This is an updated note body")
      expect(json_response["tags"]).to eq([ "updated", "example" ])
      expect(json_response["user_id"]).to eq(note.user_id)
    end
  end

  describe "DELETE /notes/:id" do
    let(:note) { create(:note) }

    it "deletes a note" do
      delete note_path(note)
      expect(response).to have_http_status(:success)
      expect(Note.count).to eq(0)
    end
  end
end
