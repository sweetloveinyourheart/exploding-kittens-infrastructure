variable "namespace" {
  type = string
}

variable "chart_version" {
  type    = string
  default = "8.3.0"
}

variable "service_type" {
  type    = string
  default = "NodePort"
}

variable "repository" {
  type = string
}
