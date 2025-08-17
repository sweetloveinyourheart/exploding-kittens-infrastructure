output "argocd_namespace" {
  value = var.argocd_namespace
}

output "argocd_service_command" {
  value = "minikube service -n ${var.argocd_namespace} argocd-server"
}

output "argocd_admin_password_command" {
  value = "kubectl -n ${var.argocd_namespace} get secret argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 -d"
}
