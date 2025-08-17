variable "kube_config_path" {
  type        = string
  default     = "~/.kube/config"
  description = "Path to kubeconfig file"
}

variable "kube_context" {
  type        = string
  default     = "minikube"
  description = "Kubernetes context"
}

variable "argocd_namespace" {
  type        = string
  default     = "argocd"
  description = "Namespace for ArgoCD"
}

variable "argocd_repo_url" {
  type        = string
  default     = "https://argoproj.github.io/argo-helm"
  description = "ArgoCD Helm repo"
}

# Local overrides
variable "argocd_chart_version" {
  default = "8.3.0"
}

variable "argocd_service_type" {
  default = "NodePort"
}
