resource "kubernetes_horizontal_pod_autoscaler_v2" "hpa" {
  metadata {
    name      = "service-hpa"
    namespace = "default"
  }

  spec {
    scale_target_ref {
      kind       = "Deployment"
      name       = var.deployment_name
      api_version = "apps/v1"
    }

    min_replicas = var.min_replicas
    max_replicas = var.max_replicas

    metric {
      type = "Resource"
      resource {
        name = "cpu"
        target {
          type                = "Utilization"
          average_utilization = 50
        }
      }
    }
  }
}
