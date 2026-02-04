require_relative 'app'

# Wrap app with logging middleware
use RequestLogger, LOGGER

# Run the application
run HelloWorldApp.new
