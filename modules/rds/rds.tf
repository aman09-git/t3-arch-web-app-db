resource "aws_db_instance" "t3_arch_db_instance" {

  identifier = "${var.project_name}-${var.environment}-mysql"

  engine         = "mysql"
  engine_version = "8.0"

  instance_class = var.instance_class

  allocated_storage = var.allocated_storage

  db_name  = var.db_name
  username = var.db_username
  password = var.db_password

  db_subnet_group_name = aws_db_subnet_group.t3_arch_db_subnet_group.name

  vpc_security_group_ids = [
    var.db_sg_id
  ]

  publicly_accessible = false

  multi_az = false

  skip_final_snapshot = true

  storage_encrypted = true

  tags = {
    Name = "${var.project_name}-${var.environment}-rds"
  }
}
