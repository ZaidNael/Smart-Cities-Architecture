#!/bin/sh

# Start nginx
nginx

WATCH_FILE="/var/www/certbot/reload_nginx"

echo ">>> Watching for reload signal..."

while true; do
  if [ -f "$WATCH_FILE" ]; then
    echo ">>> Detected reload signal, reloading NGINX..."
    nginx -s reload
    rm -f "$WATCH_FILE"
  fi
  sleep 10
done