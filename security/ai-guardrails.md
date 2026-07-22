# AI Security Guardrails for AKS Deployment

This document outlines baseline guardrails for running AI-enabled workloads or AI-assisted automation in the AKS migration project.

## 1. Identity and Access
- Use managed identities instead of long-lived secrets where possible.
- Grant least-privilege RBAC roles to workloads and GitHub Actions.
- Store secrets in Azure Key Vault and reference them securely.

## 2. Network Security
- Restrict ingress with NGINX Ingress and Azure Firewall where applicable.
- Enforce private endpoints for data services.
- Disable public access for internal APIs unless required.
- Example Kubernetes policy: [network-policy.yaml](network-policy.yaml)
- Example Azure policy: [azure-policy.json](azure-policy.json)
- Apply them with [apply-policy-commands.ps1](apply-policy-commands.ps1)

## 3. Data Protection
- Encrypt data at rest and in transit.
- Avoid logging sensitive prompts, tokens, or secrets.
- Apply data retention and purge policies for AI prompts and outputs.

## 4. Model and Application Safety
- Validate and sanitize all user input before sending it to AI services.
- Use allowlists for tool access and downstream systems.
- Apply rate limiting and abuse detection for public-facing endpoints.

## 5. Supply Chain Security
- Pin image versions and scan containers for vulnerabilities.
- Use signed images and trusted registries such as ACR.
- Review dependencies regularly and keep base images updated.

## 6. Monitoring and Auditing
- Enable Azure Monitor, Prometheus, and Grafana for observability.
- Log security-relevant events and access attempts.
- Alert on unusual API usage, secret exposure, or failed authentication.

## 7. Governance
- Define acceptable use policies for AI-generated content.
- Review prompts, responses, and model behavior for bias, hallucination, and compliance risks.
- Maintain incident response playbooks for AI-related issues.
