---
name: fastapi-dapr-agent
description: Scaffold and deploy a FastAPI microservice with Dapr sidecar
---

# FastAPI Dapr Agent Skill

## When to Use
- Creating a new microservice (e.g., Triage, Concepts, or Debug Agent).
- Implementing event-driven communication via Dapr/Kafka.

## Instructions
1. Scaffold service: `python scripts/scaffold_service.py <service_name>`
2. Build Docker image: `./scripts/build_image.sh <service_name>`
3. Deploy to K8s: `./scripts/deploy_k8s.sh <service_name>`

## Validation
- [ ] Service responds on `/health`
- [ ] Dapr sidecar is injected and 'Running'
- [ ] Service is successfully subscribed to the required Kafka topics
