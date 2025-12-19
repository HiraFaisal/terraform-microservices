module "microservices" {
  source        = "./orchestrators/kubernetes"
  service_count = var.service_count
  replicas      = var.replicas

  providers = {
    kubernetes = kubernetes
  }
}

module "networking" {
  source = "./networking/cni"

  providers = {
    kubernetes = kubernetes
  }
}

module "secrets" {
  source = "./security/secrets"

  providers = {
    kubernetes = kubernetes
  }
}

module "hpa" {
  source          = "./scaling/hpa"
  deployment_name = module.microservices.microservices_names[0]
  min_replicas    = 1
  max_replicas    = 5

  providers = {
    kubernetes = kubernetes
  }
}
