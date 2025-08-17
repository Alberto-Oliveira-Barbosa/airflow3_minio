#!/bin/bash

# Load .env variables (if exist)
if [ -f .env ]; then
  set -a
  source .env
  set +a
fi

PROJECT_NAME=${COMPOSE_PROJECT_NAME:-data-engineer-project-template}

services=("minio" "airflow")

echo "🔍 Checking containers for project '$PROJECT_NAME'..."

for service in "${services[@]}"; do
  # Use a more flexible name filter
  container_id=$(docker ps -q -f "name=${PROJECT_NAME}_${service}")

  if [ -z "$container_id" ]; then
    echo "⚠️ Container '$service' is NOT running. Attempting to start..."
    COMPOSE_PROJECT_NAME=$PROJECT_NAME docker compose up -d $service
    sleep 10
    container_id=$(docker ps -q -f "name=${PROJECT_NAME}_${service}")
    if [ -z "$container_id" ]; then
      echo "❌ Failed to start container '$service'. Check logs."
    else
      echo "✅ Container '$service' started successfully (ID: $container_id)."
    fi
  else
    echo "✅ Container '$service' is running (ID: $container_id)."
  fi
done

echo "🎉 Check completed."
