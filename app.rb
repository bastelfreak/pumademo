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
class HelloWorldApp
  def call(env)
    ['200', {'Content-Type' => 'text/html'}, ['<h1>Hello World!</h1>']]
  end
end

# Export the logger for use in config.ru
LOGGER = logger
