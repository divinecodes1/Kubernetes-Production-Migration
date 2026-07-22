#!/bin/bash
set -euo pipefail

RELEASE_NAME="${RELEASE_NAME:-migration}"
NAMESPACE="${NAMESPACE:-migration-prod}"
CHART_DIR="${CHART_DIR:-./helm/microservices}"

helm upgrade --install "$RELEASE_NAME" "$CHART_DIR" \
  --namespace "$NAMESPACE" \
  --create-namespace \
  --set image.repository="${REGISTRY:-yourregistry.azurecr.io}" \
  --set image.tag="${IMAGE_TAG:-latest}"
