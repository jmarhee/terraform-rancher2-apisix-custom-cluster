variable "rancher2_access_key" {
  type        = string
  description = "Rancher2 access key"
}

variable "rancher2_secret_key" {
  type        = string
  description = "Rancher2 secret key"
}

variable "rancher2_api_url" {
  type        = string
  description = "Rancher2 API URL"
}

variable "cluster_name" {
  type        = string
  description = "Name of the custom cluster"
}

variable "kubernetes_version" {
  type        = string
  description = "Kubernetes version for the custom cluster"
  default     = "v1.33.5+rke2r1"
}

variable "cni" {
  type        = string
  description = "Container Network Interface (CNI) plugin for the custom cluster"
  default     = "calico"
}
