resource "aws_launch_template" "app_lt" {

  name_prefix   = "${var.project_name}-${var.environment}-app-lt"
  image_id      = var.ami_id
  instance_type = var.instance_type

  key_name = var.key_name

  vpc_security_group_ids = [
    var.app_sg_id
  ]

  iam_instance_profile {
    name = var.instance_profile_name
  }

  user_data = base64encode(
    templatefile("${path.module}/userdata.sh", {
      rds_endpoint = var.rds_endpoint
      db_name      = var.db_name
      db_username  = var.db_username
      db_password  = var.db_password
    })
  )

  tag_specifications {

    resource_type = "instance"

    tags = {
      Name = "${var.project_name}-${var.environment}-app"
      Tier = "Application"
    }
  }
}
