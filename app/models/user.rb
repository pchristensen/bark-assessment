# The requiremetns don't specify anything about the User model, so it's mostly
#   a placeholder for auth and the relation with Notes.
class User < ApplicationRecord
  validates :username, presence: true

  has_many :notes, dependent: :destroy
end
