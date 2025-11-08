require 'rails_helper'

RSpec.describe 'Employees API', type: :request do
  describe 'POST /employees' do
    it 'creates with valid params' do
      payload = { employee: { full_name: 'Alice', job_title: 'SE', country: 'India', salary_cents: 120_000 } }
      post '/employees', params: payload
      expect(response).to have_http_status(:created)
      data = JSON.parse(response.body)
      expect(data['full_name']).to eq('Alice')
      expect(data['salary_cents']).to eq(120_000)
    end

    it 'returns 422 for invalid params' do
      post '/employees', params: { employee: { full_name: '' } }
      expect(response).to have_http_status(:unprocessable_entity)
      data = JSON.parse(response.body)
      expect(data['errors']).to be_present
    end
  end

  describe 'GET /employees' do
    it 'lists employees' do
      create(:employee)
      get '/employees'
      expect(response).to have_http_status(:ok)
      data = JSON.parse(response.body)
      expect(data).to be_a(Array)
      expect(data.size).to eq(1)
    end
  end

  describe 'GET /employees/:id' do
    it 'shows an employee' do
      emp = create(:employee, full_name: 'Bob')
      get "/employees/#{emp.id}"
      expect(response).to have_http_status(:ok)
      data = JSON.parse(response.body)
      expect(data['full_name']).to eq('Bob')
    end
  end

  describe 'PATCH /employees/:id' do
    it 'updates an employee' do
      emp = create(:employee, job_title: 'SE')
      patch "/employees/#{emp.id}", params: { employee: { job_title: 'Senior SE' } }
      expect(response).to have_http_status(:ok)
      data = JSON.parse(response.body)
      expect(data['job_title']).to eq('Senior SE')
    end
  end

  describe 'DELETE /employees/:id' do
    it 'destroys an employee' do
      emp = create(:employee)
      delete "/employees/#{emp.id}"
      expect(response).to have_http_status(:no_content)
      expect(Employee.exists?(emp.id)).to be_falsey
    end
  end

  describe 'POST /employees/:id/calculate_salary' do
  it 'returns gross, tds, net for employee salary' do
    emp = create(:employee, country: 'India', salary_cents: 15_000)
    post "/employees/#{emp.id}/calculate_salary"
    expect(response).to have_http_status(:ok)
    data = JSON.parse(response.body)
    expect(data['gross_cents']).to eq(15000)
    expect(data['tds_cents']).to eq(1500)
    expect(data['net_cents']).to eq(13500)
  end

  describe 'GET /employees/:id (not found)' do
  it 'returns 404 for missing employee' do
    get '/employees/999999'
    expect(response).to have_http_status(:not_found)
  end
end
end
end