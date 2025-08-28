provider "aws" {
  region = var.region
}

module "vpc" {
  source = "./modules/vpc"

  vpc_name         = var.vpc_name
  vpc_cidr_block   = var.vpc_cidr_block
  region           = var.region
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  common_tags      = var.common_tags
}

resource "aws_security_group" "alb" {
  name        = "${var.vpc_name}-alb-sg"
  description = "Security group for ALB"
  vpc_id      = module.vpc.vpc_id

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(
    {
      Name = "${var.vpc_name}-alb-sg"
    },
    var.common_tags
  )
}

module "alb" {
  source = "./modules/alb"

  alb_name                = var.alb_name
  alb_security_group_id   = aws_security_group.alb.id
  subnet_ids              = module.vpc.public_subnet_ids
  vpc_id                  = module.vpc.vpc_id
  certificate_arn         = var.certificate_arn
  default_target_group_name = var.default_target_group_name
  target_groups           = var.target_groups
  common_tags             = var.common_tags
}