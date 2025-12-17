output "cluster_node_registration_command" {
  value = nonsensitive(rancher2_cluster_v2.custom_cluster.cluster_registration_token.0.insecure_node_command)
}

output "roles" {
  value = "Select roles for node from: --etcd --controlplane --worker"
}

output "cluster_id" {
  value = rancher2_cluster_v2.custom_cluster.id
}
