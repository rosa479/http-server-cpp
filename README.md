# http-server-cpp

A minimal multithreaded HTTP/1.1 server in C++23.

## Features

- HTTP/1.1 request parsing (method, path, headers, body)
- Multithreaded — one detached `std::thread` per connection
- Persistent connections (keep-alive) with `Connection: close` support
- `gzip` response compression via `zlib` when the client sends `Accept-Encoding: gzip`
- Endpoints:
  - `GET /` — returns `200 OK`
  - `GET /echo/{str}` — echoes `{str}` as `text/plain`
  - `GET /user-agent` — returns the request's `User-Agent` header
  - `GET /files/{name}` — serves a file from the directory passed via `--directory`
  - `POST /files/{name}` — writes the request body to the named file

## Build

Requires CMake ≥ 3.13, a C++23 compiler, and system `zlib` + `pthreads`.

```sh
cmake -B build -S .
cmake --build ./build
```

Or use the convenience script:

```sh
./run.sh
```

## Run

The server listens on port `4221`.

```sh
./build/http-server --directory /tmp/data
```

`--directory` is the root used by the `/files/{name}` endpoints. It is optional if you don't use those routes.

## Example

```sh
$ curl -v http://localhost:4221/echo/hello
< HTTP/1.1 200 OK
< Content-Length: 5
< Content-Type: text/plain
hello

$ curl -v -H "Accept-Encoding: gzip" http://localhost:4221/echo/hello --output -
< Content-Encoding: gzip
< Content-Length: 25
...

$ echo "file body" | curl -v -X POST --data-binary @- http://localhost:4221/files/note.txt
< HTTP/1.1 201 Created

$ curl http://localhost:4221/files/note.txt
file body
```

## Project structure

```
.
├── CMakeLists.txt   # Build config
├── src/
│   └── main.cpp     # Server, parser, router, gzip
└── run.sh           # Local build + run helper
```
