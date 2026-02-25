# frozen_string_literal: true

REDIS = Redis.new(
  url: ENV.fetch("REDIS_URL", "redis://localhost:6379/0"),
  timeout: 5
)

Rails.logger.info "Redis connected to #{ENV.fetch('REDIS_URL', 'redis://localhost:6379/0')}" if defined?(Rails.logger) && Rails.logger
