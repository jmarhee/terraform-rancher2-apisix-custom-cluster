resource "rancher2_cluster_v2" "custom_cluster" {
  name               = var.cluster_name
  kubernetes_version = var.kubernetes_version
  rke_config {
    machine_global_config = <<EOF
      cni: "${var.cni}"
      disable-kube-proxy: false
      ingress-controller: none
      EOF
    additional_manifest   = <<EOF
---
apiVersion: v1
kind: Namespace
metadata:
  name: ingress-apisix
---
apiVersion: helm.cattle.io/v1
kind: HelmChart
metadata:
  name: apisix
  namespace: ingress-apisix
spec:
  chart: apisix
  repo: https://apache.github.io/apisix-helm-chart
  targetNamespace: ingress-apisix
  set:
    apisix.deployment.role: traditional
    apisix.deployment.role_traditional.config_provider: yaml
    etcd.enabled: "false"
    ingress-controller.enabled: "true"
    ingress-controller.config.provider.type: apisix-standalone
    ingress-controller.apisix.adminService.namespace: ingress-apisix
    ingress-controller.gatewayProxy.createDefault: "true"
  EOF
  }
}
