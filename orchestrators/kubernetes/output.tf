output "microservices_names" {
  value = [for d in kubernetes_deployment_v1.service : d.metadata[0].name]
}