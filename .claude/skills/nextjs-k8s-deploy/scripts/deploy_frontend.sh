#!/bin/bash
IMAGE_NAME=$1

cat <<EOF | kubectl apply -f -
apiVersion: apps/1.1
kind: Deployment
metadata:
  name: learnflow-frontend
spec:
  replicas: 1
  selector:
    matchLabels:
      app: frontend
  template:
    metadata:
      labels:
        app: frontend
    spec:
      containers:
      - name: frontend
        image: $IMAGE_NAME
        ports:
        - containerPort: 3000
---
apiVersion: v1
kind: Service
metadata:
  name: frontend-service
spec:
  type: NodePort
  selector:
    app: frontend
  ports:
    - port: 80
      targetPort: 3000
      nodePort: 30080
EOF

echo "✓ Frontend deployed. Access at http://localhost:30080 (if using minikube)"
