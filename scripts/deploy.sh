#!/bin/bash
set -euo pipefail

REGISTRY="${REGISTRY:-yourregistry.azurecr.io}"
IMAGE_TAG="${IMAGE_TAG:-latest}"

for svc in gateway user-service order-service; do
  echo "Building ${svc} image..."
  docker build -t "$REGISTRY/${svc}:${IMAGE_TAG}" "./apps/${svc}"
done

echo "Images built successfully."
echo "Next: push images to ACR and apply manifests with kubectl."
