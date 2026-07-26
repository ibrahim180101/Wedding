variable "aws_region" {
  default = "us-east-1"
}

variable "ecr_repository_name" {
  default = "frontend-repo"
}

variable "ecs_cluster_name" {
  default = "frontend-cluster"
}

variable "ecs_service_name" {
  default = "frontend-service"
}

variable "task_family" {
  default = "frontend-task"
}
