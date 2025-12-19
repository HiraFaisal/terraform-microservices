provider "kubernetes" {
  host                   = "https://127.0.0.1:54909"
  cluster_ca_certificate = file("C:/Users/HP/.minikube/ca.crt")
  client_certificate     = file("C:/Users/HP/.minikube/profiles/minikube/client.crt")
  client_key             = file("C:/Users/HP/.minikube/profiles/minikube/client.key")
}
