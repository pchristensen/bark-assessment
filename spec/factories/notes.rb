FactoryBot.define do
  factory :note do
    title { Faker::Lorem.sentence }
    body { Faker::Lorem.paragraph }
    tags { Faker::Lorem.words(number: 3) }
    user { create(:user) }
  end
end
