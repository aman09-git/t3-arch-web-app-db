resource "aws_lb_target_group" "t3_arch_tg" {
  name     = "${var.project_name}-${var.environment}-tg"
  port     = 80
  protocol = "HTTP"


  vpc_id = var.vpc_id


  health_check {
    enabled             = true
    path                = "/"
    interval            = 30
    timeout             = 5
    protocol            = "HTTP"
    healthy_threshold   = 2
    unhealthy_threshold = 2
    matcher             = "200-299"

  }

  tags = {
    Name = "${var.project_name}-${var.environment}-tg"
  }
}
