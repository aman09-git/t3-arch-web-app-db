output "dashboard_name" {
  value = aws_cloudwatch_dashboard.main.dashboard_name
}

output "sns_topic_arn" {
  value = aws_sns_topic.alerts.arn
}

output "log_group_name" {
  value = aws_cloudwatch_log_group.application.name
}

output "cloud_init_log_group" {
  value = aws_cloudwatch_log_group.cloud_init.name
}

output "nginx_access_log_group" {
  value = aws_cloudwatch_log_group.nginx_access.name
}

output "nginx_error_log_group" {
  value = aws_cloudwatch_log_group.nginx_error.name
}
