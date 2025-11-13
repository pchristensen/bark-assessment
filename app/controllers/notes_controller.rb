class NotesController < ApplicationController
  # GET /notes
  def index
    # TODO: This will need to be filtered by user once I add auth
    notes = Note.all
    render json: notes
  end

  # GET /notes/:id
  def show
    note = Note.find(params[:id])
    render json: note
  end

  # POST /notes
  def create
    note = Note.create!(note_params)
    render json: note
  end

  # PUT /notes/:id
  def update
    note = Note.find(params[:id])
    note.update!(note_params)
    render json: note
  end

  # DELETE /notes/:id
  def destroy
    note = Note.find(params[:id])
    note.destroy
    render json: { message: "Note deleted" }
  end

  private

  def note_params
    params.require(:note).permit(:title, :body, :user_id, tags: [])
  end
end
