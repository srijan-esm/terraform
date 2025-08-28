vpc_name = "test-peekuppay-asia"
vpc_cidr_block = "10.0.0.0/16"
region = "ap-southeast-1"
public_subnet_cidrs = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
private_subnet_cidrs = ["10.0.101.0/24", "10.0.102.0/24", "10.0.103.0/24"]
alb_name = "test-peekuppay-asia-alb"
certificate_arn = "arn:aws:acm:ap-southeast-1:041643429379:certificate/10450e82-502f-48aa-98c6-68229ade044d" # Replace with your ACM certificate ARN for HTTPS, e.g., "arn:aws:acm:us-east-1:123456789012:certificate/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
default_target_group_name = "default-app-tg"
target_groups = {
  "example_app" = {
    name        = "example-app-tg"
    port        = 80
    protocol    = "HTTP"
    target_type = "instance"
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
common_tags = {
  Project     = "test-peekuppay-asia"
  Environment = "devops"
}