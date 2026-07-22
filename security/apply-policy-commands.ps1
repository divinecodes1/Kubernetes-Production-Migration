# Apply Kubernetes NetworkPolicy
kubectl apply -f .\security\network-policy.yaml

# Optional: verify it was created
kubectl get networkpolicy -n migration-prod

# Apply Azure Policy definition
az deployment sub create `
  --name "aks-policy-demo" `
  --location "westeurope" `
  --template-file .\security\azure-policy.json

# Optional: assign the policy at the subscription scope
az policy assignment create `
  --name "require-aks-private-cluster" `
  --display-name "Require AKS private cluster" `
  --policy "require-aks-private-cluster" `
  --scope "/subscriptions/$(az account show --query id -o tsv)"
