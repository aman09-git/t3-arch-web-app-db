variable "project_name" {
  description = "Project Name"
  type        = string
}

variable "environment" {
  description = "Environment"
  type        = string
}

variable "alb_arn_suffix" {
  description = "ALB ARN Suffix"
  type        = string
}

variable "autoscaling_group_name" {
  description = "Auto Scaling Group Name"
  type        = string
}

variable "rds_identifier" {
  description = "RDS Instance Identifier"
  type        = string
}

variable "notification_email" {
  description = "Email for SNS notifications"
  type        = string
}
