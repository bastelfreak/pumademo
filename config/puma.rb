# Puma configuration file

# Bind to port 9292
bind 'tcp://0.0.0.0:9292'

# Control server configuration
activate_control_app 'tcp://0.0.0.0:9293', { auth_token: 'secret' }

# Number of threads
threads 0, 5

# Logging
stdout_redirect nil, nil, true
