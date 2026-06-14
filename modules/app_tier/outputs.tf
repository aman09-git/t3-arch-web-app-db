output "app_asg_name" {
  value = aws_autoscaling_group.app_asg.name
}

output "app_launch_template_id" {
  value = aws_launch_template.app_lt.id
}
