# The requiremetns don't specify anything about the User model, so it's mostly
#   a placeholder for auth and the relation with Notes.
class User < ApplicationRecord
  API_KEY_LENGTH = 16
  validates :username, presence: true
  validates :api_key, presence: true, uniqueness: true
  has_secure_token :api_key

  has_many :notes, dependent: :destroy

  before_create :generate_api_key

  def regenerate_api_key!
    # Even though this is just calling generate_api_key, it's clearer that the
    #   public API method is to *re*generate it. *Generating* only happens
    #   on creation
    generate_api_key
    save!
  end

  private

  def generate_api_key
    self.api_key = SecureRandom.hex(16)
    while User.exists?(api_key: self.api_key)
      self.api_key = SecureRandom.hex(API_KEY_LENGTH)
    end
  end
end
