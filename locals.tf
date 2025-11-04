variable "aws_region" {
  type        = string
  description = "AWS region for both clusters"
  default     = "us-east-1"
}

variable "cluster_version" {
  type        = string
  description = "EKS version"
  default     = "1.30"
}

variable "tags" {
  type        = map(string)
  default     = { Project = "gitops-dual-eks", Owner = "you" }
}
