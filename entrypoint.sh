#!/bin/sh
set -eu

if [ -z "${SMOKE_MESSAGE:-}" ]; then
  echo "SMOKE_MESSAGE missing" >&2
  exit 42
fi

printf '%s\n' '{"status":"ok","service":"clan-static-nginx","version":"1.0.0","secret":"loaded"}' > /usr/share/nginx/html/healthz
exec nginx -g 'daemon off;'
