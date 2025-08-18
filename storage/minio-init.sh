#!/bin/sh

# Wait for MinIO to be ready
sleep 5

# Set variables
export MINIO_ROOT_USER=
export MINIO_ROOT_PASSWORD=

# Create a bucket using mc (MinIO Client)
mc alias set myminio http://minio:9000 $MINIO_ROOT_USER $MINIO_ROOT_PASSWORD
mc mb myminio/smartc-bucket --ignore-existing