resource "aws_route53_zone" "t3_arch_zone" {

  name = var.domain_name

  tags = {
    Name        = "${var.project_name}-${var.environment}-zone"
    Environment = var.environment
  }
}
