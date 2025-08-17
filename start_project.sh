#!/bin/bash

echo "🚀 Starting project: data-engineer-project-template..."

# Remove .gitkeep files
find . -name '.gitkeep' -type f -delete

echo "📦 Building and starting Docker containers..."
docker compose up -d --build

echo "⏳ Waiting for Airflow to be ready..."
CONTAINER_NAME="data-engineer-project-template-airflow-1"

# Espera até o arquivo de senha existir e ter conteúdo
PASSWORD_FILE="./airflow/config/admin_password.txt"
MAX_WAIT=120  # 2 minutos
WAIT_INTERVAL=5
ELAPSED=0

while [ ! -s "$PASSWORD_FILE" ] && [ $ELAPSED -lt $MAX_WAIT ]; do
  echo "⏳ Waiting for Airflow to generate password... ($ELAPSED/$MAX_WAIT seconds)"
  sleep $WAIT_INTERVAL
  ELAPSED=$((ELAPSED + WAIT_INTERVAL))
done

if [ -s "$PASSWORD_FILE" ]; then
  PASSWORD=$(cat "$PASSWORD_FILE")
  echo -e "\n🔗 Access your services:"
  echo "🌐 Airflow: http://localhost:8080"
  echo "    👤 USER: admin"
  echo "    🔐 PASSWORD: $PASSWORD"
  echo "📦 MinIO: http://localhost:9001"
  echo "    👤 USER: minioadmin"
  echo "    🔐 PASSWORD: minioadmin"
else
  echo "❌ Failed to get Airflow password after $MAX_WAIT seconds"
  echo "ℹ️ Check the logs with: docker compose logs airflow"
  exit 1
fi

echo -e "\n✅ Environment is up and running!"
