#!/usr/bin/env bash
set -e

cd /home/kaiapi/aiasaka

docker stop aiasaka || true
docker rm aiasaka || true
docker rmi aiasaka || true

docker build --no-cache -t aiasaka .
