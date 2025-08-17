#!/bin/bash
set -ex

echo "⚙️ Setting up MinIO..."

echo "🔍 Variables:"
echo "MINIO_ROOT_USER=${MINIO_ROOT_USER}"
echo "BUCKETS_LIST=${BUCKETS_LIST}"

echo "🕒 Waiting for MinIO to be available..."
while ! curl -f http://minio:9000/minio/health/live; do
  echo "⏳ Connecting to MinIO..."
  sleep 5
done

echo "🔌 Add alias to MinIO..."
mc alias set minio http://minio:9000 ${MINIO_ROOT_USER} ${MINIO_ROOT_PASSWORD} --api S3v4

echo "🪣 Creating buckets..."
IFS=" " read -ra buckets <<< "${BUCKETS_LIST}"
for bucket in "${buckets[@]}"; do
  echo "Checking bucket: ${bucket}"
  if mc ls minio/${bucket} > /dev/null 2>&1; then
    echo "Bucket ${bucket} already exists. Skipping creation."
  else
    echo "Creating bucket: ${bucket}"
    mc mb minio/${bucket}
  fi
  
  echo "Setting public download policy on bucket: ${bucket}"
  mc anonymous set download minio/${bucket} || echo "⚠️ Failed to set public policy on bucket ${bucket}"
done

echo "✅ MinIO successfully configured!"
mc ls minio/
