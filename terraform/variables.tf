variable "aws_region" {
  default = "us-east-1"
}

variable "ecr_repository_name" {
  default = "wedding-repository"
}

variable "ecs_cluster_name" {
  default = "wedding-cluster"
}

variable "ecs_service_name" {
  default = "wedding-service"
}

variable "task_family" {
  default = "wedding-task"
}
