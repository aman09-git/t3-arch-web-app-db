resource "aws_route_table" "t3_arch_public_rt" {
  vpc_id = aws_vpc.t3_arch.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.t3_arch_igw.id
  }

  tags = {
    Name = "${var.project_name}-${var.environment}-public-rt"
  }
}

resource "aws_route_table" "t3_arch_private_rt" {
  vpc_id = aws_vpc.t3_arch.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.t3_nat.id
  }

  tags = {
    Name = "${var.project_name}-${var.environment}-private_app_-rt"
  }
}

resource "aws_route_table_association" "t3_arch_public_rt_assoc" {
  count          = length(var.public_subnet_cidrs)
  route_table_id = aws_route_table.t3_arch_public_rt.id
  subnet_id      = aws_subnet.public_alb_subnet[count.index].id
}

resource "aws_route_table_association" "t3_arch_public_rt_assoc_web" {
  count          = length(var.web_tier_public_subnet_cidrs)
  route_table_id = aws_route_table.t3_arch_public_rt.id
  subnet_id      = aws_subnet.web_tier_public[count.index].id
}

resource "aws_route_table_association" "t3_arch_private_rt_assoc_db" {
  count          = length(var.database_subnet_cidrs)
  route_table_id = aws_route_table.t3_arch_private_rt.id
  subnet_id      = aws_subnet.db_private[count.index].id
}

resource "aws_route_table_association" "t3_arch_private_rt_assoc_backend" {
  count          = length(var.private_app_subnet_cidrs)
  route_table_id = aws_route_table.t3_arch_private_rt.id
  subnet_id      = aws_subnet.private_app[count.index].id
}
