require 'rails_helper'

RSpec.describe 'Salary Metrics', type: :request do
  before do
    create(:employee, country: 'India', salary_cents: 10_000)
    create(:employee, country: 'India', salary_cents: 20_000)
    create(:employee, country: 'United States', salary_cents: 30_000)
  end

  it 'returns min, max, avg by country' do
    get '/metrics/salaries', params: { country: 'India' }
    expect(response).to have_http_status(:ok)
    data = JSON.parse(response.body)
    expect(data['country']).to eq('India')
    expect(data['min_cents']).to eq(10000)
    expect(data['max_cents']).to eq(20000)
    expect(data['avg_cents']).to eq(15000)
  end

  it 'returns avg by job_title' do
    create(:employee, job_title: 'SE', salary_cents: 40_000, country: 'India')
    create(:employee, job_title: 'SE', salary_cents: 60_000, country: 'India')
    get '/metrics/salaries', params: { job_title: 'SE' }
    expect(response).to have_http_status(:ok)
    data = JSON.parse(response.body)
    expect(data['job_title']).to eq('SE')
    expect(data['avg_cents']).to eq(50000)
  end

  it 'returns 400 if neither param is provided' do
    get '/metrics/salaries'
    expect(response).to have_http_status(:bad_request)
  end
end