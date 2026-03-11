resource "aws_security_group" "frontend_alb" {
  name        = "${local.name_prefix}-frontend-alb"
  description = "Ingress for the public frontend ALB."
  vpc_id      = module.network.vpc_id

  ingress {
    description      = "HTTP from the internet"
    from_port        = 80
    to_port          = 80
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

  egress {
    description = "All outbound"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.common_tags, { Name = "${local.name_prefix}-frontend-alb" })
}

resource "aws_security_group" "backend_alb" {
  name        = "${local.name_prefix}-backend-alb"
  description = "Ingress for the public backend ALB."
  vpc_id      = module.network.vpc_id

  ingress {
    description      = "HTTP from the internet"
    from_port        = 80
    to_port          = 80
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

  egress {
    description = "All outbound"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.common_tags, { Name = "${local.name_prefix}-backend-alb" })
}

resource "aws_security_group" "frontend_service" {
  name        = "${local.name_prefix}-frontend-svc"
  description = "Only the frontend ALB may reach the frontend ECS service."
  vpc_id      = module.network.vpc_id

  ingress {
    description     = "Frontend traffic from ALB"
    from_port       = var.frontend_container_port
    to_port         = var.frontend_container_port
    protocol        = "tcp"
    security_groups = [aws_security_group.frontend_alb.id]
  }

  egress {
    description = "All outbound"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.common_tags, { Name = "${local.name_prefix}-frontend-svc" })
}

resource "aws_security_group" "backend_service" {
  name        = "${local.name_prefix}-backend-svc"
  description = "Only the backend ALB may reach the backend ECS service."
  vpc_id      = module.network.vpc_id

  ingress {
    description     = "Backend traffic from ALB"
    from_port       = var.backend_container_port
    to_port         = var.backend_container_port
    protocol        = "tcp"
    security_groups = [aws_security_group.backend_alb.id]
  }

  egress {
    description = "All outbound"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.common_tags, { Name = "${local.name_prefix}-backend-svc" })
}

resource "aws_security_group" "rds" {
  name        = "${local.name_prefix}-rds"
  description = "PostgreSQL access only from the backend ECS service."
  vpc_id      = module.network.vpc_id

  ingress {
    description     = "PostgreSQL from backend ECS"
    from_port       = var.db_port
    to_port         = var.db_port
    protocol        = "tcp"
    security_groups = [aws_security_group.backend_service.id]
  }

  tags = merge(local.common_tags, { Name = "${local.name_prefix}-rds" })
}
