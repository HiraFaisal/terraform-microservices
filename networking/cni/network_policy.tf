resource "kubernetes_network_policy_v1" "zero_trust" {
  metadata {
    name      = "zero-trust"
    namespace = "default"
  }

  spec {
    pod_selector {
      match_labels = {}
    }

    policy_types = ["Ingress", "Egress"]
  }
}
