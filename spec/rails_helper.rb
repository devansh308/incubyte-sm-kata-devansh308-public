# This file is copied to spec/ when you run 'rails generate rspec:install'
require 'spec_helper'

ENV['RAILS_ENV'] ||= 'test'
require_relative '../config/environment'

# Prevent database truncation if the environment is production
abort('The Rails environment is running in production mode!') if Rails.env.production?

# Load RSpec Rails
require 'rspec/rails'

# Add additional requires below this line. Rails is not loaded until this point!

# If/when you add custom helpers or shared contexts under spec/support, uncomment this:
# Rails.root.glob('spec/support/**/*.rb').sort_by(&:to_s).each { |f| require f }

# Checks for pending migrations and applies them before tests are run.
begin
  ActiveRecord::Migration.maintain_test_schema!
rescue ActiveRecord::PendingMigrationError => e
  abort e.to_s.strip
end

# Quiet down Rails logs in test runs (keeps spec output clean)
Rails.logger.level = :warn if Rails.logger

RSpec.configure do |config|
  # If you plan to use fixtures (optional), keep this path
  config.fixture_paths = [
    Rails.root.join('spec/fixtures')
  ]

  # Use transactions for speed and isolation
  config.use_transactional_fixtures = true

  # Enable ActiveRecord support (default). To disable, uncomment:
  # config.use_active_record = false

  # Auto mix-in request/controller/model/etc. behaviors based on file location
  config.infer_spec_type_from_file_location!

  # Hide Rails internals in stack traces
  config.filter_rails_from_backtrace!

  # FactoryBot: allow build(:...), create(:...) without prefix
  # Make sure you have factory_bot_rails in Gemfile (development, test)
  config.include FactoryBot::Syntax::Methods
end