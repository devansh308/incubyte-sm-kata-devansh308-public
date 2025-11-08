class SalaryMetrics
  def by_country(country)
    scope = Employee.where(country: country)
    {
      'country' => country,
      'min_cents' => scope.minimum(:salary_cents) || 0,
      'max_cents' => scope.maximum(:salary_cents) || 0,
      'avg_cents' => (scope.average(:salary_cents)&.to_f&.round || 0)
    }
  end

  def avg_by_job_title(job_title)
    scope = Employee.where(job_title: job_title)
    {
      'job_title' => job_title,
      'avg_cents' => (scope.average(:salary_cents)&.to_f&.round || 0)
    }
  end
end