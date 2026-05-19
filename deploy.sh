#!/usr/bin/env bash
set -e

cd /home/kaiapi/aiasaka

echo "Stopping old container..."
docker stop aiasaka || true
docker rm aiasaka || true

echo "Building image..."
docker build --no-cache -t aiasaka .

echo "Starting container..."
docker run -d \
  --name aiasaka \
  --restart unless-stopped \
  --env-file .env \
  aiasaka

echo "Deployment complete!"
docker logs --tail=50 aiasaka
