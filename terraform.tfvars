# --- Example Configuration ---
# Customize these values for your deployment

aws_region          = "us-east-1"
vpc_cidr_block      = "10.0.0.0/16"
availability_zones  = ["us-east-1a", "us-east-1b", "us-east-1c"]
num_public_subnets  = 1
num_private_subnets = 2
alb_internal        = false
