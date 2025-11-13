class CreateNotes < ActiveRecord::Migration[8.1]
  def change
    create_table :notes do |t|
      t.string :title
      t.text :body
      t.text :tags
      t.belongs_to :user, null: false, foreign_key: true

      t.timestamps
    end

    add_index :notes, [ :user_id, :created_at ]
  end
end
