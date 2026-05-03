#!/bin/bash
set -e

rm -f /app/tmp/pids/server.pid

if [[ "$@" == *"rails server"* ]]; then
  bin/rails tailwindcss:build
  bin/rails tailwindcss:watch &
fi

exec bundle exec "$@"