FactoryBot.define do
  factory :user do
    username { Faker::Internet.username }

    after(:create) do |note, evaluator|
      note.regenerate_api_key!
    end
  end
end
