class Note < ApplicationRecord
  belongs_to :user, required: true
  validates :title, presence: true
  serialize :tags, coder: JSON

  after_initialize do
    self.tags ||= []
  end
end
