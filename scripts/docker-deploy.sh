#!/usr/bin/env bash
set -euo pipefail

IMAGE_NAME=${IMAGE_NAME:-torna-mcp:latest}
CONTAINER_NAME=${CONTAINER_NAME:-torna-mcp}
HOST_PORT=${PORT:-3000}
HOST_BIND=${HOST:-0.0.0.0}

BUILDER_IMAGE=${BUILDER_IMAGE:-docker.m.daocloud.io/library/node:20}
RUNTIME_IMAGE=${RUNTIME_IMAGE:-docker.m.daocloud.io/library/node:20-alpine}

# Build image with mirror-friendly base images
docker build \
  --build-arg BUILDER_IMAGE="$BUILDER_IMAGE" \
  --build-arg RUNTIME_IMAGE="$RUNTIME_IMAGE" \
  -t "$IMAGE_NAME" .

# Stop/remove previous container if exists
docker rm -f "$CONTAINER_NAME" >/dev/null 2>&1 || true

# Run container
docker run -d \
  --name "$CONTAINER_NAME" \
  -p ${HOST_PORT}:3000 \
  -e HOST="$HOST_BIND" \
  -e PORT=3000 \
  "$IMAGE_NAME"

echo "Container '$CONTAINER_NAME' is running at http://localhost:${HOST_PORT}/mcp"
