resource "helm_release" "argocd" {
  name             = "argocd"
  repository       = "https://argoproj.github.io/argo-helm"
  chart            = "argo-cd"
  version          = var.chart_version
  namespace        = var.namespace
  create_namespace = true

  values  = compact([var.argocd_values])
  timeout = 900
}

resource "helm_release" "apps" {
  name       = "app-of-apps"
  chart      = "${path.module}/charts/app-of-apps"
  namespace  = var.namespace
  depends_on = [helm_release.argocd]

  values = [yamlencode({ apps = var.apps })]
}

