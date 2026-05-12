#!/bin/bash

cd /home/kaiapi/aiasaka || exit

echo "Stopping container..."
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
