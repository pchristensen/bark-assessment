require 'rails_helper'

RSpec.describe User, type: :model do
  context "validations" do
    it { should validate_presence_of(:username) }
    it { should validate_presence_of(:api_key) }
    it { should validate_uniqueness_of(:api_key) }
  end

  context "associations" do
    it { should have_many(:notes).dependent(:destroy) }
  end

  context "callbacks" do
    it "generates a unique API key" do
      user = create(:user)
      expect(user.api_key).to be_present
    end
  end
end
