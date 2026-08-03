#!/bin/bash
# Deploys the MinIO object storage server used throughout this lab.
# NOTE: change MINIO_ROOT_PASSWORD before using outside a disposable lab VM.

docker run -d \
  --name minio-server \
  -p 9000:9000 -p 9001:9001 \
  -e "MINIO_ROOT_USER=admin" \
  -e "MINIO_ROOT_PASSWORD=admin12345" \
  -v ~/minio-lab/data:/data \
  minio/minio server /data --console-address ":9001"

echo "MinIO server starting. Console: http://localhost:9001  API: http://localhost:9000"
