resource "aws_eip" "nat" {
  domain = "vpc"
  tags = {
    Name = "${var.project_name}-${var.environment}-nat-eip"
  }
}


resource "aws_nat_gateway" "t3_nat" {
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.public_alb_subnet[0].id

  depends_on = [aws_internet_gateway.t3_arch_igw]

  tags = {
    Name = "${var.project_name}-${var.environment}-nat-gateway"
  }

}
