# Week 3 – Kubernetes & Terraform

## Project Overview

This project demonstrates container orchestration using Kubernetes and infrastructure provisioning using Terraform with the local Docker provider.

### Technologies Used

- Kubernetes
- Minikube
- Docker Desktop
- Docker
- Terraform
- PostgreSQL
- Flask
- Git and GitHub

---

## Part 1: Kubernetes Deployment

### Application Architecture

A Flask Todo REST API application is deployed on Minikube with PostgreSQL as its database.

**Components:**
- Flask Deployment with 2 replicas
- PostgreSQL Deployment with persistent storage
- Kubernetes Service for Flask and PostgreSQL
- ConfigMap for application configuration
- Secret for PostgreSQL credentials
- Readiness and liveness probes
- CPU and memory requests and limits
- Rolling update and rollback

### Kubernetes Files

| File | Purpose |
|---|---|
| `configmap.yaml` | Application configuration |
| `secret.example.yaml` | Example database credentials |
| `postgres.yaml` | PostgreSQL Deployment, Service and PVC |
| `flask-deployment.yaml` | Flask Deployment and Service |

### Deployment Instructions

Start Minikube:

```bash
minikube start --driver=docker --cpus=2 --memory=2048
```

Create the Kubernetes Secret locally:

1. Copy `secret.example.yaml` to `secret.yaml`.
2. Replace the placeholder password with your own password.
3. Keep `secret.yaml` out of Git.

Apply the Kubernetes resources:

```bash
kubectl apply -f kubernetes/configmap.yaml
kubectl apply -f kubernetes/secret.yaml
kubectl apply -f kubernetes/postgres.yaml
kubectl apply -f kubernetes/flask-deployment.yaml
```

Check deployments and pods:

```bash
kubectl get deployments
kubectl get pods
kubectl get services
```

### Application Testing

Forward the Flask Service to localhost:

```bash
kubectl port-forward service/flask-service 8082:80
```

Test the health endpoint:

```bash
curl http://localhost:8082/health
```

Create a Todo:

```bash
curl -X POST http://localhost:8082/todos \
-H "Content-Type: application/json" \
-d '{"title":"Kubernetes deployment test"}'
```

Retrieve Todos:

```bash
curl http://localhost:8082/todos
```

### Rolling Update

Update the Deployment configuration:

```bash
kubectl set env deployment/flask-app APP_VERSION=v2
```

Check rollout status:

```bash
kubectl rollout status deployment/flask-app
kubectl rollout history deployment/flask-app
```

### Rollback

Restore the previous Deployment revision:

```bash
kubectl rollout undo deployment/flask-app
kubectl rollout status deployment/flask-app
```

---

## Part 2: Terraform Infrastructure Provisioning

### Overview

Terraform is used with the local Docker provider to provision an Nginx Docker image and container.

**Resources created:**
- Docker image: `nginx:alpine`
- Docker container: `week3-terraform-nginx`
- Port mapping: `8083:80`

### Terraform Files

| File | Purpose |
|---|---|
| `main.tf` | Provider, variables, resources and outputs |
| `.terraform.lock.hcl` | Provider dependency lock file |

### Terraform Commands

Navigate to the Terraform directory:

```bash
cd terraform
```

Initialize Terraform:

```bash
terraform init
```

Validate configuration:

```bash
terraform validate
```

Preview infrastructure changes:

```bash
terraform plan
```

Create infrastructure:

```bash
terraform apply
```

Type `yes` when prompted.

Access the Nginx application:

```text
http://localhost:8083
```

View Terraform outputs:

```bash
terraform output
```

Destroy infrastructure:

```bash
terraform destroy
```

Type `yes` when prompted.

---

## Learning Outcomes

- Deployed a multi-replica Flask application on Kubernetes.
- Configured PostgreSQL with persistent storage.
- Used Kubernetes ConfigMaps and Secrets.
- Implemented health probes and resource limits.
- Practiced rolling updates and rollback.
- Provisioned Docker infrastructure using Terraform.
- Used Terraform variables and outputs.
- Executed the Terraform init, validate, plan, apply and destroy lifecycle.

---

**Project:** Week 3 – Kubernetes & Terraform  
**Author:** Adhithya  
**GitHub:** [Adhithya20](https://github.com/Adhithya20)