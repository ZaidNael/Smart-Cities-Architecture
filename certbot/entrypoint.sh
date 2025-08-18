#!/bin/sh

# Make sure the webroot exists
mkdir -p /var/www/certbot
mkdir -p /etc/letsencrypt

# # Install curl if not present (Alpine Linux)
# if ! command -v curl >/dev/null 2>&1; then
#   echo ">>> Installing curl"
#   apk add --no-cache curl
# fi
# # Wait for NGINX to be ready (certbot needs to respond to HTTP challenge)
# echo "Waiting for NGINX..."
# until curl -s http://router/.well-known/ || curl -s http://localhost/.well-known/; do
#  echo "NGINX not ready. Retrying in 5s..."
#   sleep 5
# done
# First-time issue if needed
if [ ! -f /etc/letsencrypt/live/smart-cities@local.com/fullchain.pem ]; then
  echo ">>> Initial certificate issuance"
  certbot certonly --webroot --webroot-path=/var/www/certbot \
    --email info@local.com --agree-tos --no-eff-email \
    -d smart-cities@local.com

fi

# Start renewal loop
while true; do
  echo ">>> Running certbot renew..."
  certbot renew
  echo ">>> Touching reload signal"
  touch /var/www/certbot/reload_nginx
  sleep 12h
done
