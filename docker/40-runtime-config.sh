#!/bin/sh

set -eu

: "${VITE_API_URL:?Set VITE_API_URL in docker.env or the container environment}"
: "${VITE_QUIZ_API_URL:?Set VITE_QUIZ_API_URL in docker.env or the container environment}"

envsubst '${VITE_API_URL} ${VITE_QUIZ_API_URL}' \
  < /usr/share/nginx/html/runtime-config.js.template \
  > /usr/share/nginx/html/runtime-config.js