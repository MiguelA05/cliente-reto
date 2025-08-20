#!/usr/bin/env sh
set -eu

# Validar que llegaron las variables
: "${AUTH_URL:?Falta AUTH_URL}"
: "${API_URL:?Falta API_URL}"
: "${CLIENT_ID:?Falta CLIENT_ID}"

# Generar config.js desde config.template.js
envsubst < /usr/share/nginx/html/config.template.js > /usr/share/nginx/html/config.js

# Iniciar Nginx
exec nginx -g 'daemon off;'
