FactoryBot.define do
  factory :employee do
    full_name { "MyString" }
    job_title { "MyString" }
    country { "MyString" }
    salary_cents { 1 }
  end
end
