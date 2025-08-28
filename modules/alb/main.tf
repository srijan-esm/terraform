resource "aws_lb" "main" {
  name               = var.alb_name
  internal           = false
  load_balancer_type = "application"
  security_groups    = [var.alb_security_group_id]
  subnets            = var.subnet_ids

  tags = merge(
    {
      Name = var.alb_name
    },
    var.common_tags
  )
}

resource "aws_lb_target_group" "default" {
  name     = var.default_target_group_name
  port     = 80
  protocol = "HTTP"
  # vpc_id is inherited from the ALB
  vpc_id   = aws_lb.main.vpc_id

  health_check {
    enabled             = true
    interval            = 30
    path                = "/"
    port                = "traffic-port"
    protocol            = "HTTP"
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 2
    matcher             = "200-299"
  }

  tags = merge(
    {
      Name = var.default_target_group_name
    },
    var.common_tags
  )
}

resource "aws_lb_target_group" "dynamic" {
  for_each = var.target_groups

  name     = each.value.name
  port     = each.value.port
  protocol = each.value.protocol
  # vpc_id is inherited from the ALB
  vpc_id   = aws_lb.main.vpc_id

  health_check {
    enabled             = each.value.health_check.enabled
    interval            = each.value.health_check.interval
    path                = each.value.health_check.path
    port                = each.value.health_check.port
    protocol            = each.value.health_check.protocol
    timeout             = each.value.health_check.timeout
    healthy_threshold   = each.value.health_check.healthy_threshold
    unhealthy_threshold = each.value.health_check.unhealthy_threshold
    matcher             = each.value.health_check.matcher
  }

  tags = merge(
    {
      Name = each.value.name
    },
    var.common_tags
  )
}

resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.main.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type = "redirect"
    redirect {
      port        = "443"
      protocol    = "HTTPS"
      status_code = "HTTP_301"
    }
  }

  tags = merge(
    {
      Name = "${var.alb_name}-http-listener"
    },
    var.common_tags
  )
}

resource "aws_lb_listener" "https" {
  load_balancer_arn = aws_lb.main.arn
  port              = 443
  protocol          = "HTTPS"
  certificate_arn   = var.certificate_arn

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.default.arn
  }

  tags = merge(
    {
      Name = "${var.alb_name}-https-listener"
    },
    var.common_tags
  )
}

resource "aws_lb_listener_rule" "https_forward_rules" {
  for_each = var.target_groups

  listener_arn = aws_lb_listener.https.arn
  priority     = 100 + index(keys(var.target_groups), each.key) # Assign unique priority

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.dynamic[each.key].arn
  }

  condition {
    host_header {
      values = each.value.host_headers
    }
  }
}