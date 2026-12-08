#!/bin/sh
# Release the latest main on the server: pull, rebuild, clean up old images.
set -e
cd "$(dirname "$0")"
git checkout main
git pull --ff-only
docker compose up -d --build
docker image prune -f
docker builder prune -f --filter until=168h
docker ps --filter name=stagekit
