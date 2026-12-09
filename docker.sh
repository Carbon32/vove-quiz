#!/bin/bash

set -eu

IMAGE_NAME="vove-quiz"
CONTAINER_NAME="vove-quiz"
ENV_FILE="docker.env"

if [ ! -f "$ENV_FILE" ]; then
  echo "Missing $ENV_FILE. Create it from docker.env.example first."
  exit 1
fi

docker build -t "$IMAGE_NAME" .
docker rm -f "$CONTAINER_NAME" >/dev/null 2>&1 || true
docker run -d --name "$CONTAINER_NAME" \
  --env-file "$ENV_FILE" \
  -p 5173:80 \
  "$IMAGE_NAME"
