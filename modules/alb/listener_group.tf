resource "aws_lb_listener" "t3_arch_listener" {
  load_balancer_arn = aws_lb.t3_arch_lb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.t3_arch_tg.arn
  }

  tags = {
    Name = "${var.project_name}-${var.environment}-listener"
  }

}
