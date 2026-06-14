
output "launch_template_id" {
  value = aws_launch_template.t3_arch_lt.id
}

output "launch_template_latest_version" {
  value = aws_launch_template.t3_arch_lt.latest_version
}

output "autoscaling_group_name" {
  value = aws_autoscaling_group.t3_arch_ag.name
}
