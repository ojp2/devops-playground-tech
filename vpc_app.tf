# module "vpc_app" {
#   source  = "terraform-aws-modules/vpc/aws"
#   version = "~> 5.5"

#   name = "vpc-app"
#   cidr = "10.20.0.0/16"

#   azs             = local.azs
#   private_subnets = ["10.20.1.0/24","10.20.2.0/24","10.20.3.0/24"]
#   public_subnets  = ["10.20.101.0/24","10.20.102.0/24","10.20.103.0/24"]

#   enable_nat_gateway = true
#   single_nat_gateway = true

#   tags = var.tags
# }
