#!/bin/sh
#
# Build and run the HTTP server locally.

set -e

(
  cd "$(dirname "$0")"
  cmake -B build -S .
  cmake --build ./build
)

exec "$(dirname "$0")/build/http-server" "$@"
