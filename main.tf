# main.tf

provider "aws" {
  region = "us-east-1"
}

# Data sources to fetch existing resources
data "aws_vpc" "existing_vpc" {
  id = "vpc-09cefe47a91560e21"
}

data "aws_security_group" "existing_sg" {
  id = "sg-011cdf87e3e1bee20"
}

data "aws_subnet" "existing_subnet" {
  id = "subnet-0298f9decefed7e24"
}

#data "aws_subnet" "public_subnet" {
  #id = "subnet-084d44183f05b104f"
#}

# ECS Cluster
resource "aws_ecs_cluster" "nginx_cluster" {
  name = "nginx-cluster"
}

# IAM role for ECS tasks
resource "aws_iam_role" "ecs_task_execution_role" {
  name = "ecsTaskExecutionRole"
  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect = "Allow",
        Principal = {
          Service = "ecs-tasks.amazonaws.com"
        },
        Action = "sts:AssumeRole"
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "ecs_task_execution_policy" {
  role       = aws_iam_role.ecs_task_execution_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}

# ECS Task Definition
resource "aws_ecs_task_definition" "nginx" {
  family                   = "nginx"
  network_mode             = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  cpu                      = "256"
  memory                   = "512"

  execution_role_arn = aws_iam_role.ecs_task_execution_role.arn

  container_definitions = jsonencode([
    {
      name      = "nginx"
      image     = "nginx:latest"
      essential = true
      portMappings = [
        {
          containerPort = 80
          hostPort      = 80
        }
      ]
    }
  ])
}

# ECS Service
resource "aws_ecs_service" "nginx_service" {
  name            = "nginx-service"
  cluster         = aws_ecs_cluster.nginx_cluster.id
  task_definition = aws_ecs_task_definition.nginx.arn
  launch_type     = "FARGATE"

  network_configuration {
    #subnets          = [data.aws_subnet.existing_subnet.id, data.aws_subnet.public_subnet.id]
    subnets          = [data.aws_subnet.existing_subnet.id]
    security_groups  = [data.aws_security_group.existing_sg.id]
    assign_public_ip = true
  }

  desired_count = 1
}
