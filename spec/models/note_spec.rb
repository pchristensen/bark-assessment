require 'rails_helper'

RSpec.describe Note, type: :model do
  context "validations" do
    it { should validate_presence_of(:title) }
  end

  context "associations" do
    it { should belong_to(:user).required }
  end

  context "serialization" do
    it { should serialize(:tags) }
  end
end
