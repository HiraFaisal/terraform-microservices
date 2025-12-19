variable "service_count" {
  type        = number
  description = "Number of microservices to deploy"
}

variable "replicas" {
  type        = number
  description = "Number of replicas per microservice"
}
