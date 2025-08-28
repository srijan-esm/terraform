variable "alb_name" {
  description = "The name of the Application Load Balancer."
  type        = string
}

variable "vpc_id" {
  description = "The ID of the VPC where the ALB will be deployed."
  type        = string
}

variable "subnet_ids" {
  description = "A list of subnet IDs for the ALB."
  type        = list(string)
}

variable "alb_security_group_id" {
  description = "The ID of the security group to associate with the ALB."
  type        = string
}

variable "certificate_arn" {
  description = "The ARN of the SSL certificate for the HTTPS listener."
  type        = string
  default     = null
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
  default = {}
}

variable "default_target_group_name" {
  description = "The name of the default target group for the HTTPS listener."
  type        = string
}

variable "common_tags" {
  description = "A map of common tags to apply to all resources."
  type        = map(string)
  default     = {}
}