---
name: postgres-k8s-setup
description: Deploy PostgreSQL on Kubernetes with schema initialization
---

# PostgreSQL Kubernetes Setup

## When to Use
- Setting up the database for the LearnFlow app.
- User needs a persistent relational database.

## Instructions
1. Run deployment: `./scripts/deploy.sh`
2. Run schema migration: `python scripts/migrate_schema.py`
3. Verify connection: `python scripts/verify_db.py`

## Validation
- [ ] Pod status is 'Running'
- [ ] Database 'learnflow' exists
- [ ] Tables 'users' and 'courses' are created
