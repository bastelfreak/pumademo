#!/usr/bin/env ruby
require 'puma'
require 'logger'

# Create a logger that writes to stdout
logger = Logger.new($stdout)

# Logging middleware
class RequestLogger
  def initialize(app, logger)
    @app = app
    @logger = logger
  end

  def call(env)
    start_time = Time.now
    status, headers, response = @app.call(env)
    duration = Time.now - start_time

    @logger.info "#{env['REQUEST_METHOD']} #{env['PATH_INFO']} - #{status} - #{(duration * 1000).round(2)}ms"

    [status, headers, response]
  end
end

# Simple Rack application
app = Proc.new do |env|
  ['200', {'Content-Type' => 'text/html'}, ['<h1>Hello World!</h1>']]
end

# Wrap app with logging middleware
app_with_logging = RequestLogger.new(app, logger)

# Configure and run Puma
Puma::Server.new(app_with_logging).tap do |server|
  server.add_tcp_listener '0.0.0.0', 9292
  logger.info "Puma starting on http://0.0.0.0:9292"
  server.run.join
end
