variable "vpc_id" {
  description = "ID of the VPC where subnets will be created."
  type        = string
}

variable "vpc_cidr_block" {
  description = "The CIDR block for the VPC to calculate subnet CIDRs."
  type        = string
}

variable "availability_zones" {
  description = "A list of Availability Zones to create subnets in."
  type        = list(string)
}

variable "num_public_subnets" {
  description = "Number of public subnets per AZ."
  type        = number
}

variable "num_private_subnets" {
  description = "Number of private subnets per AZ."
  type        = number
}
