resource "aws_lb" "internal_alb" {

  name               = "${var.project_name}-${var.environment}-internal-alb"
  internal           = true
  load_balancer_type = "application"

  security_groups = [
    var.internal_alb_sg_id
  ]

  subnets = var.backend_subnet_ids

  enable_deletion_protection = false

  tags = {
    Name = "${var.project_name}-${var.environment}-internal-alb"
  }
}
