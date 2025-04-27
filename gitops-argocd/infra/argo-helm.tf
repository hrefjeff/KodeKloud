resource "kubernetes_namespace" "argocd" {
  metadata {
    name = "argocd"
  }
}

resource "kubernetes_namespace" "team1" {
  metadata {
    name = "team1"
  }
}

resource "kubernetes_namespace" "team2" {
  metadata {
    name = "team2"
  }
}

resource "kubernetes_namespace" "team3" {
  metadata {
    name = "team3"
  }
}

resource "helm_release" "argocd" {
  name       = "test-argo-cd"
  namespace  = "argocd"
  repository = "https://argoproj.github.io/argo-helm"
  chart      = "argo-cd"
  version    = "7.8.28"

  # https://github.com/argoproj/argo-helm/blob/main/charts/argo-cd/values.yaml
  set = [
    {
      name  = "configs.params.server.insecure"
      value = "true"
    },
    {
      name  = "server.service.type"
      value = "NodePort"
    },
    {
      name  = "server.service.nodePortHttp"
      value = 30080
    },
    {
      name  = "server.service.nodePortHttps"
      value = 30443
    },
    {
      name  = "dex.enabled"
      value = "false"
    }
  ]

  depends_on = [
    kubernetes_namespace.argocd,
  ]
}

# resource "helm_release" "nginx" {
#   name       = "my-nginx"
#   repository = "oci://registry-1.docker.io/bitnamicharts"
#   chart      = "nginx-ingress-controller"

#   namespace  = "nginx-demo"

#   create_namespace = true
# }
