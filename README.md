# Exploding Kittens Infrastructure

Terraform setup for local **Minikube** + **ArgoCD**.

## Prerequisites
- [Terraform >=1.7](https://www.terraform.io/downloads)
- [Minikube](https://minikube.sigs.k8s.io/docs/start/)
- [kubectl](https://kubernetes.io/docs/tasks/tools/)

## Local infra

### Provisioning

1. Start minikube:
```bash
   minikube start
   kubectl config use-context minikube
```

2. Deploy infrastructure:
```bash
    cd environments/local
    terraform init
    terraform plan
    terraform apply -auto-approve
```

### ArgoCD

1. Access ArgoCD UI:
```bash
    minikube service -n argocd argocd-server
```

2. Get initial admin password:
```bash
    kubectl -n argocd get secret argocd-initial-admin-secret \
    -o jsonpath="{.data.password}" | base64 -d; echo
```
