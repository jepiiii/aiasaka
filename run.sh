#!/usr/bin/env bash
set -e

docker run -d \
  --name aiasaka \
  --restart unless-stopped \
  --env-file .env \
  aiasaka
