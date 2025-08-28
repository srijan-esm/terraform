variable "aws_region" {
  description = "The AWS region to deploy resources in."
  type        = string
  default     = "us-east-1"
}

variable "vpc_cidr_block" {
  description = "The CIDR block for the VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "availability_zones" {
  description = "A list of Availability Zones to use."
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}

variable "num_public_subnets" {
  description = "The number of public subnets to create in each Availability Zone."
  type        = number
  default     = 1
}

variable "num_private_subnets" {
  description = "The number of private subnets to create in each Availability Zone."
  type        = number
  default     = 1
}

variable "alb_internal" {
  description = "Whether the Application Load Balancer should be internal."
  type        = bool
  default     = false
}
