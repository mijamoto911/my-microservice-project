output "argocd_url_hint" {
  value = "kubectl get svc -n ${var.namespace} argocd-server -o wide"
}
output "argocd_admin_password_cmd" {
  value = "kubectl -n ${var.namespace} get secret argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 -d; echo"
}
