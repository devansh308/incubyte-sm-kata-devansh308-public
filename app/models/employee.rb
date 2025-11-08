class Employee < ApplicationRecord
  before_validation :normalize_country

  validates :full_name, :job_title, :country, presence: true
  validates :salary_cents, numericality: { only_integer: true, greater_than_or_equal_to: 0 }

  private

  def normalize_country
    self.country = country.to_s.strip
  end
end