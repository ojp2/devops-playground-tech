# main.tf

# provider "aws" {
#   region = "us-east-1"
#   access_key = data.vault_aws_access_credentials.creds.access_key
#   secret_key = data.vault_aws_access_credentials.creds.secret_key
# }

# provider "vault" {
#   address = "http://127.0.0.1:8200"
#   auth_login {
#     path = "auth/approle/login"
#     method = "aws"
#     parameters = {
#       role_id = "92dd8c70-1b3c-5c91-d153-fe26deecc82c"
#       secret_id = "d012e43a-386a-4c34-4180-12c56d32f6ef"
#     }
#   }
# }


#main.tf

provider "aws" {
  region = "us-east-1"
  access_key = data.vault_aws_access_credentials.cred.access_key
  secret_key = data.vault_aws_access_credentials.cred.secret_key
}

provider "vault" {
  address = "http://34.201.167.120:8200"
  skip_child_token = true

  auth_login {
    path = "auth/approle/login"

    parameters = {
      role_id = "263dcd7e-512a-809c-4c8b-c16ff80d7d26"
      secret_id = "e7a0862c-5043-cabe-08bc-d5dd93dfa8e2"
    }
  }
}

data "vault_aws_access_credentials" "cred" {
  backend = "aws"
  role = "full-access-role"
}

# resource "aws_instance" "example" {
#   ami = "ami-0c7217cdde317cfec"
#   instance_type = "t2.micro"

#   tags = {
#     secret = data.vault_kv_secret_v2.example.data["username"]
#   }
# }


# Data sources to fetch existing resources
#data "aws_vpc" "existing_vpc" {
  #id =# "vpc-09cefe47a91560e21"
#}

#data "aws_security_group" "existing_sg" {
  #id = "sg-011cdf87e3e1bee20"
#}

#data "aws_subnet" "existing_subnet" {
  #id = "subnet-0b344b16b026d38df"
#}

#data "aws_subnet" "public_subnet" {
  #id = "subnet-084d44183f05b104f"
#}

#data "aws_route53_zone" "main" {
  #name = "hicloudtechnology.com"  # Replace with your domain name
#}

# ECS Cluster
#resource "aws_ecs_cluster" "nginx_cluster" {
  #name = "nginx-cluster"
#}

# IAM role for ECS tasks
#resource "aws_iam_role" "ecs_task_execution_role" {
  #name = "ecsTaskExecutionRole"
  #assume_role_policy = jsonencode({
    #Version = "2012-10-17",
    #Statement = [
      #{
        #Effect = "Allow",
        #Principal = {
          #Service = "ecs-tasks.amazonaws.com"
        #},
        #Action = "sts:AssumeRole"
      #}
    #]
  #})
#}

#resource "aws_iam_role_policy_attachment" "ecs_task_execution_policy" {
  #role       = aws_iam_role.ecs_task_execution_role.name
  #policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
#}

# ECS Task Definition
#resource "aws_ecs_task_definition" "nginx" {
  #family                   = "nginx"
  #network_mode             = "awsvpc"
  #requires_compatibilities = ["FARGATE"]
  #cpu                      = "256"
  #memory                   = "512"

  #execution_role_arn = aws_iam_role.ecs_task_execution_role.arn

  #container_definitions = jsonencode([
    #{
      #name      = "nginx"
      #image     = "nginx:latest"
      #essential = true
      #portMappings = [
        #{
          #containerPort = 80
          #hostPort      = 80
        #}
      #]
    #}
  #])
#}

# Load Balancer
#resource "aws_lb" "nginx_lb" {
  #name               = "nginx-lb"
  #internal           = false
  #load_balancer_type = "application"
  #security_groups    = [data.aws_security_group.existing_sg.id]
  #subnets            = [data.aws_subnet.existing_subnet.id, data.aws_subnet.public_subnet.id]
#}

# Target Group
#resource "aws_lb_target_group" "nginx_tg" {
  #name     = "nginx-tg"
  #port     = 80
  #protocol = "HTTP"
  #vpc_id   = data.aws_vpc.existing_vpc.id
  #target_type = "ip"

  #health_check {
    #interval            = 30
    #path                = "/"
    #protocol            = "HTTP"
    #timeout             = 5
    #healthy_threshold   = 2
    #unhealthy_threshold = 2
  #}
#}

# Load Balancer Listener
#resource "aws_lb_listener" "nginx_listener" {
  #load_balancer_arn = aws_lb.nginx_lb.arn
  #port              = "80"
  #protocol          = "HTTP"

  #default_action {
    #type             = "forward"
    #target_group_arn = aws_lb_target_group.nginx_tg.arn
  #}
#}

# ECS Service
#resource "aws_ecs_service" "nginx_service" {
  #name            = "nginx-service"
  #cluster         = aws_ecs_cluster.nginx_cluster.id
  #task_definition = aws_ecs_task_definition.nginx.arn
  #launch_type     = "FARGATE"

  #network_configuration {
    #subnets          = [data.aws_subnet.existing_subnet.id, data.aws_subnet.public_subnet.id]
    #security_groups  = [data.aws_security_group.existing_sg.id]
    #assign_public_ip = true
  #}

  #load_balancer {
    #target_group_arn = aws_lb_target_group.nginx_tg.arn
    #container_name   = "nginx"
    #container_port   = 80
  #}

  #desired_count = 1
#}

# Route 53 Record
#resource "aws_route53_record" "nginx_record" {
  #zone_id = data.aws_route53_zone.main.zone_id
  #name    = "tech"  # Replace with your desired subdomain
  #type    = "A"

  #alias {
    #name                   = aws_lb.nginx_lb.dns_name
    #zone_id                = aws_lb.nginx_lb.zone_id
    #evaluate_target_health = true
  #}
#}
