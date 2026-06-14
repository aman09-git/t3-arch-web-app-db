resource "aws_internet_gateway" "t3_arch_igw" {
  vpc_id = aws_vpc.t3_arch.id

  tags = {
    Name = "${var.project_name}-${var.environment}-igw"
  }
}
