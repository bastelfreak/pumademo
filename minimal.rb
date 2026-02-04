#!/usr/bin/env ruby
require 'puma'

# Simple Rack application
app = Proc.new do |env|
  ['200', {'Content-Type' => 'text/html'}, ['<h1>Hello World!</h1>']]
end

# Configure and run Puma
Puma::Server.new(app).tap do |server|
  server.add_tcp_listener '0.0.0.0', 9292
  server.run.join
end
