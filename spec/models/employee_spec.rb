require 'rails_helper'

RSpec.describe Employee, type: :model do
  subject do
    described_class.new(
      full_name: 'Alice Doe',
      job_title: 'Software Engineer',
      country: 'India',
      salary_cents: 120_000
    )
  end

  it 'is valid with required attributes' do
    expect(subject).to be_valid
  end

  it 'requires full_name' do
    subject.full_name = nil
    expect(subject).not_to be_valid
    expect(subject.errors[:full_name]).to include("can't be blank")
  end

  it 'requires job_title' do
    subject.job_title = ''
    expect(subject).not_to be_valid
    expect(subject.errors[:job_title]).to include("can't be blank")
  end

  it 'requires country' do
    subject.country = nil
    expect(subject).not_to be_valid
    expect(subject.errors[:country]).to include("can't be blank")
  end

  it 'requires non-negative salary_cents' do
    subject.salary_cents = -1
    expect(subject).not_to be_valid
    expect(subject.errors[:salary_cents]).to include('must be greater than or equal to 0')
  end
end