variable "deployment_name" {
  type        = string
  description = "The name of the deployment the HPA should target"
}

variable "min_replicas" {
  type    = number
  default = 1
}

variable "max_replicas" {
  type    = number
  default = 5
}
