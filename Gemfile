source "https://rubygems.org"

ruby "3.4.4"

# Core Rails
gem "rails", "~> 8.0.3"
gem "pg", "~> 1.1"                          # PostgreSQL for ActiveRecord
gem "puma", ">= 5.0"                        # Web server

# Background Jobs & Cache
gem "sidekiq", "~> 7.2"
gem "solid_cache"
gem "solid_queue"
gem "solid_cable"

# API & Pagination
gem "active_model_serializers"
gem "kaminari"
gem "pundit"                                # Authorization

# Performance / DevOps
gem "bootsnap", require: false              # Faster boot via caching
gem "kamal", require: false                 # Docker deploy (kamal-deploy.org)
gem "thruster", require: false              # HTTP asset caching for Puma

# Platform-specific
gem "tzinfo-data", platforms: %i[windows jruby] # Windows timezone support

# Development & Test tools
gem "rspec-rails", group: [:development, :test]

group :development, :test do
  gem "debug", platforms: %i[mri windows], require: "debug/prelude"  # Debugger
  gem "brakeman", require: false                # Security scanner
  gem "rubocop-rails-omakase", require: false   # Rails style linting
end

# Optional: Uncomment if needed
# gem "jbuilder"                               # JSON builder
# gem "bcrypt", "~> 3.1.7"                     # has_secure_password
