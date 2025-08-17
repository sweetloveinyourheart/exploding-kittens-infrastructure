module "k8s" {
  source          = "../../modules/k8s-cluster"
  kube_config_path = var.kube_config_path
  kube_context     = var.kube_context
}

module "argocd" {
  source        = "../../modules/argocd"
  namespace     = var.argocd_namespace
  repository    = var.argocd_repo_url
  chart_version = var.argocd_chart_version
  service_type  = var.argocd_service_type
}
