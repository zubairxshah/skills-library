#!/bin/bash
# Add Bitnami repo if not present
helm repo add bitnami https://charts.bitnami.com/bitnami
helm repo update

# Deploy Postgres in the 'db' namespace
kubectl create namespace db --dry-run=client -o yaml | kubectl apply -f -

helm install postgres bitnami/postgresql --namespace db \
  --set auth.database=learnflow \
  --set auth.username=admin \
  --set auth.password=p@ssword123 \
  --set primary.persistence.enabled=false # Set to true for production

echo "✓ PostgreSQL deployment initiated in namespace 'db'"
