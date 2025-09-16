variable "cluster_name" { type = string }
variable "cluster_host" { type = string }
variable "cluster_ca_b64" { type = string }

variable "namespace" {
  type    = string
  default = "jenkins"
}

variable "chart_version" {
  type    = string
  default = null
}

variable "service_type" {
  type    = string
  default = "LoadBalancer"
}

variable "jenkins_values" {
  type    = string
  default = ""
}
