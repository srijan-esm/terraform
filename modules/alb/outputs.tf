output "alb_arn" {
  description = "The ARN of the ALB."
  value       = aws_lb.main.arn
}

output "alb_dns_name" {
  description = "The DNS name of the ALB."
  value       = aws_lb.main.dns_name
}

output "alb_zone_id" {
  description = "The Zone ID of the ALB."
  value       = aws_lb.main.zone_id
}

output "http_listener_arn" {
  description = "The ARN of the HTTP listener."
  value       = aws_lb_listener.http.arn
}

output "https_listener_arn" {
  description = "The ARN of the HTTPS listener."
  value       = aws_lb_listener.https.arn
}

output "default_target_group_arn" {
  description = "The ARN of the default target group."
  value       = aws_lb_target_group.default.arn
}

output "dynamic_target_group_arns" {
  description = "A map of ARNs of the dynamic target groups."
  value       = { for k, v in aws_lb_target_group.dynamic : k => v.arn }
}