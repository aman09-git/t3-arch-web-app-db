resource "aws_secretsmanager_secret" "db_credentials" {

  name = "${var.project_name}/${var.environment}/database"

  description = "Database credentials"

  recovery_window_in_days = 7

  tags = {
    Environment = var.environment
  }
}
