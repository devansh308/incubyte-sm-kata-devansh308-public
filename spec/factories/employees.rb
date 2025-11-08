FactoryBot.define do
  factory :employee do
    full_name { Faker::Name.name }
    job_title { 'Software Engineer' }
    country { 'India' }
    salary_cents { 120_000 }
  end
end