variable "vpc_id" { type = string }
variable "subnet_ids" { type = list(string) }
variable "security_group_ids" { type = list(string) }
variable "internal" { type = bool }
variable "target_group_port" { type = number }
variable "target_group_protocol" { type = string }
variable "health_check_path" { type = string }
