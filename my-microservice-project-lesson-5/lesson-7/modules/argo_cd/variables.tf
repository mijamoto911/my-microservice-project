variable "cluster_name" { type = string }
variable "cluster_host" { type = string }
variable "cluster_ca_b64" { type = string }

variable "namespace" {
  type    = string
  default = "argocd"
}

variable "chart_version" {
  type    = string
  default = null
}

variable "argocd_values" {
  type    = string
  default = ""
}

variable "apps" {
  type = list(object({
    name            = string
    namespace       = string
    repo_url        = string
    target_revision = string
    path            = string
  }))
  default = []
}
