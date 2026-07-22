# Kubernetes Production Migration

This workspace contains a production-oriented sample project for a Kubernetes migration scenario targeting AKS. It now demonstrates:

- containerized microservices
- Docker Compose for local development
- Kubernetes manifests for AKS deployment
- Helm-based packaging for repeatable releases
- rolling updates and health checks
- release validation and deployment coordination
- CI/CD automation for image build and deployment
- Prometheus and Grafana monitoring scaffolding

## Architecture

The reference deployment includes three sample services:

- API Gateway
- User Service
- Order Service

These services can be expanded to match a larger 12-service production estate.

## Project Structure

- apps/ - sample Flask-based microservices
- k8s/ - raw Kubernetes manifests
- helm/microservices/ - Helm chart for AKS deployments
- monitoring/ - Prometheus and Grafana values files
- .github/workflows/ - CI/CD workflow
- scripts/ - deployment helpers

## Quick Start

1. Install Docker and Docker Compose.
2. Run:
   ```bash
   docker compose up --build
   ```
3. Open:
   - http://localhost:8000/ for the gateway
   - http://localhost:8001/ for the user service
   - http://localhost:8002/ for the order service

## AKS Deployment

### Using raw manifests

```bash
kubectl apply -f k8s/namespace.yaml
kubectl apply -f k8s/configmap.yaml
kubectl apply -f k8s/secret-template.yaml
kubectl apply -f k8s/deployment-secrets.yaml
kubectl apply -f k8s/service.yaml
kubectl apply -f k8s/ingress-controller.yaml
```

> Replace the placeholder ACR credentials in k8s/secret-template.yaml before applying it.

### Using Helm

```bash
helm lint helm/microservices
helm upgrade --install migration helm/microservices \
  --namespace migration-prod \
  --create-namespace \
  --set image.repository=<your-acr-name>.azurecr.io \
  --set image.tag=latest
```

## Monitoring

Prometheus and Grafana manifests are available under monitoring/ for direct Kubernetes deployment:

```bash
kubectl apply -f monitoring/prometheus.yaml
kubectl apply -f monitoring/grafana.yaml
```

## AI Security Guardrails

A baseline security reference for AI-enabled workloads is available in [security/ai-guardrails.md](security/ai-guardrails.md).

Enforceable policy examples are available in:
- [security/network-policy.yaml](security/network-policy.yaml)
- [security/azure-policy.json](security/azure-policy.json)
- [security/apply-policy-commands.ps1](security/apply-policy-commands.ps1)

## GitHub Actions Deployment

A GitHub Actions workflow is included at [.github/workflows/aks-deploy.yml](.github/workflows/aks-deploy.yml). It will:

- validate the Python services,
- build and push images to ACR,
- authenticate to AKS,
- deploy the Helm chart to the cluster.

Required repository secrets:

- ACR_LOGIN_SERVER
- ACR_USERNAME
- ACR_PASSWORD
- AZURE_CREDENTIALS
- AKS_NAME
- AKS_RESOURCE_GROUP

## Notes

This project is intentionally lightweight but structured like a real AKS rollout starter for onboarding, demos, and reference implementations.
