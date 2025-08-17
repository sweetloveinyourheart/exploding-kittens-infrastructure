resource "helm_release" "argocd" {
  name             = "argocd"
  repository       = var.repository
  chart            = "argo-cd"
  namespace        = var.namespace
  create_namespace = true
  version          = var.chart_version

  set = [
    {
      name  = "server.service.type"
      value = var.service_type
    }
  ]
}
