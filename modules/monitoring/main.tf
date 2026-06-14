resource "aws_sns_topic" "alerts" {
  name = "${var.project_name}-${var.environment}-alerts"
}

resource "aws_sns_topic_subscription" "email" {

  topic_arn = aws_sns_topic.alerts.arn

  protocol = "email"

  endpoint = var.notification_email
}

resource "aws_cloudwatch_log_group" "application" {
  name              = "/${var.project_name}/${var.environment}/application"
  retention_in_days = 14
}

resource "aws_cloudwatch_metric_alarm" "alb_5xx" {

  alarm_name = "${var.project_name}-${var.environment}-alb-5xx"

  comparison_operator = "GreaterThanThreshold"

  evaluation_periods = 2

  metric_name = "HTTPCode_ELB_5XX_Count"

  namespace = "AWS/ApplicationELB"

  period = 300

  statistic = "Sum"

  threshold = 10

  dimensions = {
    LoadBalancer = var.alb_arn_suffix
  }

  alarm_actions = [
    aws_sns_topic.alerts.arn
  ]
}

resource "aws_cloudwatch_metric_alarm" "alb_latency" {

  alarm_name = "${var.project_name}-${var.environment}-alb-latency"

  comparison_operator = "GreaterThanThreshold"

  evaluation_periods = 2

  metric_name = "TargetResponseTime"

  namespace = "AWS/ApplicationELB"

  period = 300

  statistic = "Average"

  threshold = 2

  dimensions = {
    LoadBalancer = var.alb_arn_suffix
  }

  alarm_actions = [
    aws_sns_topic.alerts.arn
  ]
}


resource "aws_cloudwatch_metric_alarm" "asg_cpu" {

  alarm_name = "${var.project_name}-${var.environment}-asg-cpu"

  comparison_operator = "GreaterThanThreshold"

  evaluation_periods = 2

  metric_name = "CPUUtilization"

  namespace = "AWS/EC2"

  period = 300

  statistic = "Average"

  threshold = 80

  alarm_actions = [
    aws_sns_topic.alerts.arn
  ]
}

resource "aws_cloudwatch_metric_alarm" "rds_storage" {

  alarm_name = "${var.project_name}-${var.environment}-rds-storage"

  comparison_operator = "LessThanThreshold"

  evaluation_periods = 2

  metric_name = "FreeStorageSpace"

  namespace = "AWS/RDS"

  period = 300

  statistic = "Average"

  threshold = 2147483648

  dimensions = {
    DBInstanceIdentifier = var.rds_identifier
  }

  alarm_actions = [
    aws_sns_topic.alerts.arn
  ]
}

resource "aws_cloudwatch_dashboard" "main" {

  dashboard_name = "${var.project_name}-${var.environment}-dashboard"

  dashboard_body = jsonencode({
    widgets = [
      {
        type   = "metric"
        width  = 12
        height = 6

        properties = {
          title = "ALB 5XX Errors"

          metrics = [
            [
              "AWS/ApplicationELB",
              "HTTPCode_ELB_5XX_Count",
              "LoadBalancer",
              var.alb_arn_suffix
            ]
          ]

          region = "us-east-1"
        }
      },

      {
        type   = "metric"
        width  = 12
        height = 6

        properties = {
          title = "RDS Free Storage"

          metrics = [
            [
              "AWS/RDS",
              "FreeStorageSpace",
              "DBInstanceIdentifier",
              var.rds_identifier
            ]
          ]

          region = "us-east-1"
        }
      }
    ]
  })
}

resource "aws_cloudwatch_log_group" "cloud_init" {
  name              = "/t3-arch/cloud-init"
  retention_in_days = 7
}

resource "aws_cloudwatch_log_group" "nginx_access" {
  name              = "/t3-arch/nginx/access"
  retention_in_days = 7
}

resource "aws_cloudwatch_log_group" "nginx_error" {
  name              = "/t3-arch/nginx/error"
  retention_in_days = 7
}
