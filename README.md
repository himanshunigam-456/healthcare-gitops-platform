# Healthcare GitOps Platform (Local, Free)

This repo contains a production-style GitOps setup for a healthcare domain platform running on a local Kubernetes cluster.

## Goals
- GitOps-driven deployments using Argo CD
- Postgres (RDS alternative) for structured clinical data
- MinIO (S3 alternative) for patient documents/reports
- Observability using Prometheus + Grafana
- Production-like structure: platform / infra / env folders
- Free and runnable on a single Ubuntu laptop

## Environments
- clinic-dev: development environment

## AWS to Local Mapping
- EKS -> k3d/k3s
- RDS (Postgres) -> Postgres on Kubernetes + PVC
- S3 -> MinIO
- ALB/NLB -> NGINX Ingress + MetalLB
- CloudWatch -> Prometheus + Grafana
