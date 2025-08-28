provider "aws" {
  region = var.aws_region
}

module "vpc" {
  source           = "./modules/vpc"
  vpc_cidr_block   = var.vpc_cidr_block
}

module "subnets" {
  source              = "./modules/subnets"
  vpc_id              = module.vpc.vpc_id
  vpc_cidr_block      = var.vpc_cidr_block
  availability_zones  = var.availability_zones
  num_public_subnets  = var.num_public_subnets
  num_private_subnets = var.num_private_subnets
}

module "network" {
  source                = "./modules/network"
  vpc_id                = module.vpc.vpc_id
  public_subnet_ids     = module.subnets.public_subnet_ids
  private_subnet_ids    = module.subnets.private_subnet_ids
  internet_gateway_id   = module.vpc.internet_gateway_id
  nat_gateway_ids       = module.subnets.nat_gateway_ids
  availability_zones    = var.availability_zones
}

module "security" {
  source = "./modules/security"
  vpc_id = module.vpc.vpc_id
}

module "alb" {
  source                = "./modules/alb"
  vpc_id                = module.vpc.vpc_id
  subnet_ids            = module.subnets.public_subnet_ids
  security_group_ids    = [module.security.alb_security_group_id]
  internal              = var.alb_internal
  target_group_port     = 80
  target_group_protocol = "HTTP"
  health_check_path     = "/"
}
