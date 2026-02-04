# minimalistic Puma application

install dependencies

```
bundle install
```

start puma

```
bundle exec minimal.rb
```

test it

```
$ curl -i http://127.0.0.1:9292
HTTP/1.1 200 OK
content-type: text/html
content-length: 21

<h1>Hello World!</h1>
```

an example with logging

```
bundle exec rake logging.rb
```

a proper puma application with config

```
$ bundle exec puma
Puma starting in single mode...
* Puma version: 7.2.0 ("On The Corner")
* Ruby version: ruby 3.4.7 (2025-10-08 revision 7a5688e2a2) +PRISM [x86_64-linux]
*  Min threads: 0
*  Max threads: 5
*  Environment: development
*          PID: 1590996
* Listening on http://0.0.0.0:9292
* Starting control server on http://0.0.0.0:9293
Use Ctrl-C to stop
I, [2026-02-04T21:22:42.928444 #1590996]  INFO -- : GET / - 200 - 0.01ms
I, [2026-02-04T21:22:48.836723 #1590996]  INFO -- : GET / - 200 - 0.0ms
I, [2026-02-04T21:22:48.940875 #1590996]  INFO -- : GET /favicon.ico - 200 - 0.0ms
^C- Gracefully stopping, waiting for requests to finish
=== puma shutdown: 2026-02-04 21:24:29 +0100 ===
- Goodbye!
```

This will start puma.
It looks for a config file in `config/puma.rb`.
You can provide a custom config with the `-C` option.
It will also load the `config.ru` file.
This will also start the puma control server, which can be accessed via pumactl.

```
$ bundle exec pumactl stats --control-token secret
Command stats sent success
{"started_at":"2026-02-04T20:22:38Z","backlog":0,"running":0,"pool_capacity":5,"busy_threads":0,"backlog_max":1,"max_threads":5,"requests_count":3,"reactor_max":1,"versions":{"puma":"7.2.0","ruby":{"engine":"ruby","version":"3.4.7","patchlevel":58}}}
```
