resource "aws_autoscaling_group" "t3_arch_ag" {
  name             = "${var.project_name}-${var.environment}-ag"
  max_size         = var.max_size
  min_size         = var.min_size
  desired_capacity = var.desired_capacity
  launch_template {
    id      = aws_launch_template.t3_arch_lt.id
    version = "$Latest"
  }
  vpc_zone_identifier       = var.web_tier_public_subnet_ids
  health_check_grace_period = 300
  target_group_arns         = [var.target_group_arn]
  health_check_type         = "ELB"


  tag {
    key                 = "Name"
    value               = "${var.project_name}-${var.environment}-web"
    propagate_at_launch = true
  }

}
