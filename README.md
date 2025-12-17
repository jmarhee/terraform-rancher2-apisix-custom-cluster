# Terraform Rancher2 APISIX Template

A Terraform template for deploying a Rancher2 custom cluster with APISIX ingress controller.

## Overview

This template creates a custom Kubernetes cluster in Rancher2 with:

- APISIX ingress controller
- Configurable CNI (default: Calico)
- [Custom cluster](https://ranchermanager.docs.rancher.com/reference-guides/cluster-configuration/rancher-server-configuration/use-existing-nodes) configuration; output will provide registration command for your cluster machines. This example does not use a node driver. 

The chart is installed via the [RKE2/K3S Helm Controller](https://docs.rke2.io/add-ons/helm); for existing clusters, install the chart via rancher2_apps_v2 or via Helm from the official documentation for APISIX. 

## Prerequisites

- Terraform >= 0.12
- Access to a Rancher2 server
- Rancher2 API credentials (access key and secret key)

## Usage

1. Copy `terraform.tfvars.example` to `terraform.tfvars` (if available) or create your own:

```hcl
rancher2_api_url    = "https://your-rancher-server/v3"
rancher2_access_key = "your-access-key"
rancher2_secret_key = "your-secret-key"
cluster_name        = "my-apisix-cluster"
```

2. Initialize Terraform:
```bash
terraform init
```

3. Plan the deployment:
```bash
terraform plan
```

4. Apply the configuration:
```bash
terraform apply
```

## Variables

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| rancher2_api_url | Rancher2 API URL | string | - | yes |
| rancher2_access_key | Rancher2 access key | string | - | yes |
| rancher2_secret_key | Rancher2 secret key | string | - | yes |
| cluster_name | Name of the custom cluster | string | - | yes |
| kubernetes_version | Kubernetes version | string | v1.33.5+rke2r1 | no |
| cni | Container Network Interface plugin | string | calico | no |

## Outputs

- `cluster_node_registration_command` - Command to register nodes to the cluster. **Note**: this is printed in plaintext for ease of use; for production use, or consumed by another TF Plan, remove `nonsensitive()` from `outputs.tf` for this output, and set `sensitive = true`.
- `roles` - Available node roles (etcd, controlplane, worker); append the desired roles to the command.
- `cluster_id` - Unique identifier of the created cluster.

## Adding Nodes

After applying the configuration, use the output command to register nodes:

```bash
# Example output command with your desired roles
curl -fL <registration-url> | sudo sh -s - --etcd --controlplane --worker
```

## Validate

To validate the cluster, run the following command:

```bash
$ kubectl port-forward -n ingress-apisix svc/apisix-gateway 9080:80 &
Forwarding from 127.0.0.1:9080 -> 9080
Forwarding from [::1]:9080 -> 9080
$ curl -Iks http://127.0.0.1:9080 | grep Server
Handling connection for 9080
Server: APISIX/3.14.1
```

To configure APISIX Routes, follow the official documentation: https://apisix.apache.org/docs/ingress-controller/getting-started/configure-routes/
