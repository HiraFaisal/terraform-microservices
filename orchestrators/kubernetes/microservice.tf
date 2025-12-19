resource "kubernetes_deployment_v1" "service" {
  count = var.service_count

  metadata {
    name = "service-${count.index}"
  }

  spec {
    replicas = var.replicas

    selector {
      match_labels = {
        app = "service-${count.index}"
      }
    }
    strategy {
      type = "RollingUpdate"

      rolling_update {
        max_unavailable = 0
        max_surge       = 1
      }
    }
    template {
      metadata {
        labels = {
          app = "service-${count.index}"
        }
      }

      spec {
        container {
          name  = "app"
          image = "hashicorp/http-echo"
          args  = ["-text=Hello from service ${count.index}"]

          resources {
            requests = {
              cpu    = "50m"
              memory = "64Mi"
            }
          }
        }
      }
    }
  }
}
