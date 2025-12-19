resource "kubernetes_cron_job_v1" "rotate_secret" {
  metadata {
    name      = "rotate-app-secret"
    namespace = "default"
  }

  spec {
    schedule = "0 0 * * *"  # every day at midnight
    job_template {
      spec {
        template {
          spec {
            container {
              name  = "rotate-secret"
              image = "bitnami/kubectl:latest"
              command = [
                "kubectl",
                "create",
                "secret",
                "generic",
                "app-secret",
                "--from-literal=password=$(uuidgen)",
                "--namespace=default",
                "--dry-run=client",
                "-o",
                "yaml"
              ]
            }
            restart_policy = "OnFailure"
          }
        }
      }
    }
  }
}
