class SalaryCalculator
  def initialize(country:, gross_cents:)
    @country = country.to_s
    @gross_cents = Integer(gross_cents)
  end

  def call
    rate = tds_rate_for(@country)
    tds_cents = (@gross_cents * rate).round
    {
      'gross_cents' => @gross_cents,
      'tds_cents' => tds_cents,
      'net_cents' => @gross_cents - tds_cents
    }
  end

  private

  def tds_rate_for(country)
    case country
    when /\AIndia\z/i
      0.10
    when /\AUnited States\z/i, /\AUSA\z/i, /\AUS\z/i
      0.12
    else
      0.0
    end
  end
end