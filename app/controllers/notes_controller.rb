class NotesController < ApplicationController
  include ApiAuthenticatable

  RECENT_NOTES_RANGE = 7.days

  # GET /notes
  def index
    # TODO: This will need to be filtered by user once I add auth
    notes = @current_user.notes
    render json: notes
  end

  def recent
    notes = @current_user.notes.where(created_at: RECENT_NOTES_RANGE.ago..Time.zone.now)
    render json: notes
  end

  def search_by_tag
    tag = params[:tag]
    notes = @current_user.notes.select { |note| note.tags.include?(tag) }
    render json: notes
  end

  # GET /notes/:id
  def show
    note = @current_user.notes.find(params[:id])
    render json: note
  end

  # POST /notes
  def create
    note = @current_user.notes.create!(note_params)
    render json: note
  end

  # PUT /notes/:id
  def update
    note = @current_user.notes.find(params[:id])
    note.update!(note_params)
    render json: note
  end

  # DELETE /notes/:id
  def destroy
    note = @current_user.notes.find(params[:id])
    note.destroy
    render json: { message: "Note deleted" }
  end

  private

  def note_params
    params.require(:note).permit(:title, :body, tags: [])
  end
end
