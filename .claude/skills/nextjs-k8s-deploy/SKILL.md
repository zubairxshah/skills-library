---
name: nextjs-k8s-deploy
description: Build and deploy a Next.js frontend to Kubernetes
---

# Next.js Kubernetes Deployment

## When to Use
- Deploying the LearnFlow student dashboard.
- Updating the frontend user interface.

## Instructions
1. Scaffold Dockerfile: `python scripts/generate_dockerfile.py`
2. Build and Push: `./scripts/build_and_tag.sh <image_name>`
3. Deploy to K8s: `./scripts/deploy_frontend.sh <image_name>`

## Validation
- [ ] Frontend Service has an External IP or NodePort.
- [ ] Browser can reach the dashboard.
- [ ] Monaco Editor loads successfully.
