#!/bin/bash
SERVICE_NAME=$1

cat <<EOF | kubectl apply -f -
apiVersion: apps/1.1
kind: Deployment
metadata:
  name: $SERVICE_NAME
spec:
  replicas: 1
  template:
    metadata:
      annotations:
        dapr.io/enabled: "true"
        dapr.io/app-id: "$SERVICE_NAME"
        dapr.io/app-port: "8000"
    spec:
      containers:
      - name: $SERVICE_NAME
        image: $SERVICE_NAME:latest
        ports:
        - containerPort: 8000
EOF

echo "✓ Deployment for $SERVICE_NAME applied with Dapr sidecar"
