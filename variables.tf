variable "region" {
  description = "The AWS region where the resources will be created."
  type        = string
  default     = "us-east-1"
}

variable "vpc_name" {
  description = "The name of the VPC."
  type        = string
  default     = "my-app-vpc"
}

variable "vpc_cidr_block" {
  description = "The CIDR block for the VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "A list of CIDR blocks for the public subnets."
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
}

variable "private_subnet_cidrs" {
  description = "A list of CIDR blocks for the private subnets."
  type        = list(string)
  default     = ["10.0.101.0/24", "10.0.102.0/24", "10.0.103.0/24"]
}

variable "alb_name" {
  description = "The name of the Application Load Balancer."
  type        = string
  default     = "my-app-alb"
}

variable "certificate_arn" {
  description = "The ARN of the SSL certificate for the HTTPS listener."
  type        = string
  default     = null # Set to your ACM certificate ARN for HTTPS
}

variable "default_target_group_name" {
  description = "The name of the default target group for the HTTPS listener."
  type        = string
  default     = "default-app-tg"
}

variable "target_groups" {
  description = "A map of target group configurations."
  type = map(object({
    name        = string
    port        = number
    protocol    = string
    target_type = string
    health_check = object({
      enabled             = bool
      interval            = number
      path                = string
      port                = string
      protocol            = string
      timeout             = number
      healthy_threshold   = number
      unhealthy_threshold = number
      matcher             = string
    })
    host_headers = list(string)
  }))
  default = {
    "example_app" = {
      name        = "example-app-tg"
      port        = 8080
      protocol    = "HTTP"
      target_type = "ip"
      health_check = {
        enabled             = true
        interval            = 30
        path                = "/health"
        port                = "traffic-port"
        protocol            = "HTTP"
        timeout             = 5
        healthy_threshold   = 2
        unhealthy_threshold = 2
        matcher             = "200-299"
      }
      host_headers = ["example.com"]
    }
  }
}

variable "common_tags" {
  description = "A map of common tags to apply to all resources."
  type        = map(string)
  default = {
    ManagedBy   = "Terraform"
    Environment = "Development"
  }
}