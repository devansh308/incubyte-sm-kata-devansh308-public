### Incubyte Salary Management API (Ruby on Rails)

An API-only Rails service implementing an employee management system with salary calculation and salary metrics. Built with a strict TDD approach, with intentional AI usage to scaffold tests and documentation while maintaining code quality.

- Language/Framework: Ruby 3.2.9, Rails 7.2.3
- Database: SQLite (dev/test)
- Testing: RSpec
- Coverage: SimpleCov (local)

### Table of Contents

- Getting Started
- Development Workflow (TDD)
- Domain Model
- API Endpoints
  - Employees
  - Salary Calculation
  - Salary Metrics
- Examples
- Testing and Coverage
- Assumptions and Decisions
- Implementation Details (including AI usage)
- Production Readiness
- Future Improvements

### Getting Started

Prerequisites:

- Ruby 3.2.9 (managed via `.ruby-version`)
- Bundler
- SQLite

Setup:

```bash
bundle install
bin/rails db:prepare
```

Run test suite:

```bash
bundle exec rspec
```

Run server:

```bash
bin/rails s
# http://localhost:3000
```

Notes:

- SimpleCov writes local coverage reports to `coverage/index.html`. The `coverage/` directory is ignored from Git.

### Development Workflow (TDD)

This project was developed with a tight Red → Green → Refactor loop:

1. Write a failing spec that describes the behavior.
2. Implement the minimal code to pass the spec.
3. Refactor keeping tests green.

Representative commit flow:

- test: add Employee model validation specs (RED)
- feat(impl): Employee model + validations (GREEN)
- test: Employees CRUD request specs (RED)
- feat(impl): EmployeesController CRUD + routes (GREEN)
- test: salary calculator service + endpoint (RED)
- feat(impl): SalaryCalculator and calculate_salary endpoint (GREEN)
- test: salary metrics endpoints (RED)
- feat(impl): Metrics::SalariesController and SalaryMetrics service (GREEN)

### Domain Model

Employee

- full_name: string (required)
- job_title: string (required)
- country: string (required)
- salary_cents: integer (required, >= 0)

Why cents? To avoid floating point precision for currency.

Validation and normalization:

- Presence validations on full_name, job_title, country
- Numericality on salary_cents (>= 0)
- Country is trimmed of surrounding whitespace

### API Endpoints

Base URL: http://localhost:3000

Employees

- POST /employees
- GET /employees
- GET /employees/:id
- PATCH /employees/:id
- DELETE /employees/:id

Salary Calculation

- POST /employees/:id/calculate_salary
  - Business rule: TDS (Tax Deducted at Source)
    - India: 10%
    - United States (US/USA): 12%
    - Others: 0%
  - Response fields: gross_cents, tds_cents, net_cents

Salary Metrics

- GET /metrics/salaries?country=India
  - Returns min_cents, max_cents, avg_cents for the given country
- GET /metrics/salaries?job_title=SE
  - Returns avg_cents for the given job title

### Examples

Create an employee:

```bash
curl -X POST http://localhost:3000/employees \
  -H "Content-Type: application/json" \
  -d '{
    "employee": {
      "full_name": "Alice Doe",
      "job_title": "Software Engineer",
      "country": "India",
      "salary_cents": 120000
    }
  }'
```

List employees:

```bash
curl http://localhost:3000/employees
```

Get an employee:

```bash
curl http://localhost:3000/employees/1
```

Update an employee:

```bash
curl -X PATCH http://localhost:3000/employees/1 \
  -H "Content-Type: application/json" \
  -d '{ "employee": { "job_title": "Senior Software Engineer" } }'
```

Delete an employee:

```bash
curl -X DELETE http://localhost:3000/employees/1
```

Calculate salary for an employee:

```bash
curl -X POST http://localhost:3000/employees/1/calculate_salary
```

Example response:

```json
{
  "gross_cents": 15000,
  "tds_cents": 1500,
  "net_cents": 13500
}
```

Metrics by country:

```bash
curl "http://localhost:3000/metrics/salaries?country=India"
```

Example response:

```json
{
  "country": "India",
  "min_cents": 10000,
  "max_cents": 20000,
  "avg_cents": 15000
}
```

Metrics by job title:

```bash
curl "http://localhost:3000/metrics/salaries?job_title=SE"
```

Example response:

```json
{
  "job_title": "SE",
  "avg_cents": 50000
}
```

### Testing and Coverage

Run all tests:

```bash
bundle exec rspec
```

View coverage:

- Open `coverage/index.html` in your browser after a test run.

Conventions:

- Request specs cover endpoints (statuses, JSON shapes).
- Model specs cover validations and basic normalization.
- Service specs cover business rules (TDS, metrics computations).

### Assumptions and Decisions

- Currency stored as integer cents to ensure precision.
- Country normalization trims whitespace; no strict country list enforced.
- TDS rules are simplified:
  - India: 10%
  - United States (US/USA): 12%
  - Others: 0%
- Metrics return zeros when no data is available.
- API is JSON-only; no HTML views or system tests required.

### Implementation Details (including AI usage)

Intentional AI usage to speed up without compromising quality:

- Tools used:
  - ChatGPT (via Abacus.AI ChatLLM Teams) to scaffold initial failing RSpec tests (request and service) and draft README structure/examples.
  - Local editor and terminal for iterative TDD, implementation, and verification.
- Where AI helped:
  - Drafted initial failing test cases for Employee CRUD, SalaryCalculator, and metrics endpoints.
  - Suggested minimal Rails API structure.
  - Helped in drafting this README and suggesting future scope(point written by myself...lol).
- Prompts (representative):
  - “Provide a TDD plan for a Rails API with Employee CRUD, a salary calculation endpoint with country-specific TDS rules, and metrics endpoints.”
  - “Generate RSpec request specs first for Employees CRUD and a service spec for SalaryCalculator; then minimal controller/service code to go green.”
  - “Draft a concise README with API usage and a transparent AI usage note.”
- Rationale:
  - Speed: bootstrap repetitive scaffolding (tests/docs) quickly.
  - Quality: use AI output as a starting point; then review, simplify, and enforce correctness through TDD.
- Human review and changes:
  - Validations, routes, and error handling tuned for the domain.
  - Thin controllers; business logic extracted into PORO services.
  - Tests refined to assert exact JSON and HTTP semantics.

This exercise is intentionally designed to assess how AI is leveraged. I used AI to work faster while maintaining quality, made conscious trade-offs (e.g., deferring heavy tooling), and stayed transparent about where and why AI was used.

### Production Readiness

- API-only Rails app; controllers are thin, business logic in services.
- Model validations enforce required attributes and numeric constraints.
- Centralized 404 handling for ActiveRecord::RecordNotFound.
- Request and service specs cover core behaviors; local coverage reporting via SimpleCov.
- Sensible defaults (e.g., salary in cents to avoid float errors).
- Considerations for scalability and maintainability captured in Future Improvements.

### Future Improvements

- Add DB indexes on employees.country and employees.job_title for faster metrics queries.
- Introduce serializers for consistent JSON structure across endpoints.
- Pagination and filtering for GET /employees.
- Data-driven TDS rules (configurable per country).
- Authentication/authorization if required by the deployment context.
- Enable RuboCop and Brakeman in CI for automated lint/security checks.
