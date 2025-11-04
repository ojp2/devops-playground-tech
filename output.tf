output "mgmt_cluster_name"      { value = module.eks_mgmt.cluster_name }
output "app_cluster_name"       { value = module.eks_app.cluster_name }
output "mgmt_cluster_endpoint"  { value = module.eks_mgmt.cluster_endpoint }
output "app_cluster_endpoint"   { value = module.eks_app.cluster_endpoint }

# Handy kubeconfigs for quick use
output "mgmt_kubeconfig" {
  value     = module.eks_mgmt.kubeconfig
  sensitive = true
}
output "app_kubeconfig" {
  value     = module.eks_app.kubeconfig
  sensitive = true
}
