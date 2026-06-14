resource "aws_launch_template" "t3_arch_lt" {
  name_prefix   = "${var.project_name}-${var.environment}-lt"
  image_id      = var.ami_id
  instance_type = var.instance_type

  vpc_security_group_ids = [var.web_sg_id]
  key_name               = var.key_name

  iam_instance_profile {
    name = var.instance_profile_name
  }

  user_data = base64encode(
    templatefile("${path.module}/user_data.sh", {
      internal_alb_dns_name = var.internal_alb_dns_name
    })
  )

  tag_specifications {
    resource_type = "instance"

    tags = {
      Name = "${var.project_name}-${var.environment}-web"
    }
  }
}


