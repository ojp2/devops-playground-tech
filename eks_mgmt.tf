# module "eks_mgmt" {
#   source  = "terraform-aws-modules/eks/aws"
#   version = "~> 20.24"

#   cluster_name    = "mgmt"
#   cluster_version = var.cluster_version

#   vpc_id     = module.vpc_mgmt.vpc_id
#   subnet_ids = module.vpc_mgmt.private_subnets

#   enable_irsa = true

#   cluster_endpoint_public_access  = true
#   cluster_endpoint_private_access = true

#   cluster_addons = {
#     coredns    = { most_recent = true }
#     kube-proxy = { most_recent = true }
#     vpc-cni    = {
#       most_recent = true
#       configuration_values = jsonencode({
#         enableNetworkPolicy = "false"
#       })
#     }
#   }

#   eks_managed_node_groups = {
#     default = {
#       desired_size   = 2
#       min_size       = 2
#       max_size       = 4
#       instance_types = ["t3.large"]
#       capacity_type  = "ON_DEMAND"
#       labels         = { role = "mgmt" }
#     }
#   }

#   # ---- EKS Access Entry (cluster-level) ----
#   access_entries = {
#     vault_admin = {
#       principal_arn = "arn:aws:iam::771846023697:user/vault-user"
#       policy_associations = {
#         admin = {
#           policy_arn  = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"
#           access_scope = { type = "cluster" }
#         }
#       }
#       # Optionally:
#       # kubernetes_groups = ["system:masters"]
#     }
#   }

#   tags = merge(var.tags, { Cluster = "mgmt" })
# }
