resource "aws_lb_target_group" "app_tg" {

  name     = "${var.project_name}-${var.environment}-app-tg"
  port     = 5000
  protocol = "HTTP"

  vpc_id = var.vpc_id

  health_check {

    enabled  = true
    path     = "/"
    protocol = "HTTP"
    port     = "traffic-port"

    healthy_threshold   = 2
    unhealthy_threshold = 2

    timeout  = 5
    interval = 30

    matcher = "200"
  }

  tags = {
    Name = "${var.project_name}-${var.environment}-app-tg"
  }
}
