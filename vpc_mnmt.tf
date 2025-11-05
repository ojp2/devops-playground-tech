# module "vpc_mgmt" {
#   source  = "terraform-aws-modules/vpc/aws"
#   version = "~> 5.5"

#   name = "vpc-mgmt"
#   cidr = "10.10.0.0/16"

#   azs             = local.azs
#   private_subnets = ["10.10.1.0/24","10.10.2.0/24","10.10.3.0/24"]
#   public_subnets  = ["10.10.101.0/24","10.10.102.0/24","10.10.103.0/24"]

#   enable_nat_gateway = true
#   single_nat_gateway = true

#   tags = var.tags
# }
