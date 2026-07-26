provider "aws" {
  region = "us-east-1"
}


# =========================
# ECR Repository
# =========================

resource "aws_ecr_repository" "wedding" {

  name = "wedding-repository"

  image_scanning_configuration {
    scan_on_push = true
  }

}


# =========================
# ECS Cluster
# =========================

resource "aws_ecs_cluster" "wedding" {

  name = "wedding-cluster"

}


# =========================
# IAM Role for ECS Task
# =========================

resource "aws_iam_role" "ecs_execution_role" {

  name = "wedding-ecs-execution-role"


  assume_role_policy = jsonencode({

    Version = "2012-10-17"

    Statement = [

      {

        Effect = "Allow"

        Principal = {

          Service = "ecs-tasks.amazonaws.com"

        }

        Action = "sts:AssumeRole"

      }

    ]

  })

}


resource "aws_iam_role_policy_attachment" "ecs_execution_policy" {

  role = aws_iam_role.ecs_execution_role.name

  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"

}



# =========================
# ECS Task Definition
# =========================

resource "aws_ecs_task_definition" "wedding" {

  family = "wedding-task"


  network_mode = "awsvpc"


  requires_compatibilities = [
    "FARGATE"
  ]


  cpu = "256"


  memory = "512"


  execution_role_arn = aws_iam_role.ecs_execution_role.arn



  container_definitions = jsonencode([

    {

      name = "wedding-container"


      image = "${aws_ecr_repository.wedding.repository_url}:latest"


      essential = true


      portMappings = [

        {

          containerPort = 80

          hostPort = 80

          protocol = "tcp"

        }

      ]

    }

  ])

}



# =========================
# ECS Service
# =========================

resource "aws_ecs_service" "wedding" {


  name = "wedding-service"


  cluster = aws_ecs_cluster.wedding.id


  task_definition = aws_ecs_task_definition.wedding.arn


  desired_count = 1


  launch_type = "FARGATE"



  network_configuration {


    subnets = [

      "subnet-0b96b8a4e04dbe252"

    ]


    security_groups = [

      "sg-0e1a0db6416b7a32b"

    ]


    assign_public_ip = true

  }


}



# =========================
# Output ECR URL
# =========================

output "ecr_repository_url" {

  value = aws_ecr_repository.wedding.repository_url

}


output "ecs_cluster_name" {

  value = aws_ecs_cluster.wedding.name

}


output "ecs_service_name" {

  value = aws_ecs_service.wedding.name

}
