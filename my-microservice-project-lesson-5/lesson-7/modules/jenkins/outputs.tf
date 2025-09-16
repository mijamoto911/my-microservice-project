output "url_hint" {
  value = "kubectl get svc -n ${var.namespace} -l app.kubernetes.io/name=jenkins -o wide"
}
output "admin_password_cmd" {
  value = "kubectl get secret jenkins -n ${var.namespace} -o jsonpath='{.data.jenkins-admin-password}' | base64 -d; echo"
}
