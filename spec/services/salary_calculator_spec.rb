require 'rails_helper'

RSpec.describe SalaryCalculator do
  it 'applies 10% TDS in India' do
    result = described_class.new(country: 'India', gross_cents: 10_000).call
    expect(result).to eq({ 'gross_cents' => 10000, 'tds_cents' => 1000, 'net_cents' => 9000 })
  end

  it 'applies 12% TDS in United States' do
    result = described_class.new(country: 'United States', gross_cents: 10_000).call
    expect(result).to eq({ 'gross_cents' => 10000, 'tds_cents' => 1200, 'net_cents' => 8800 })
  end

  it 'applies 0% TDS in other countries' do
    result = described_class.new(country: 'France', gross_cents: 10_000).call
    expect(result).to eq({ 'gross_cents' => 10000, 'tds_cents' => 0, 'net_cents' => 10000 })
  end
end