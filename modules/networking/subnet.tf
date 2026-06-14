resource "aws_subnet" "public_alb_subnet" {
  count                   = length(var.public_subnet_cidrs)
  vpc_id                  = aws_vpc.t3_arch.id
  cidr_block              = var.public_subnet_cidrs[count.index]
  availability_zone       = var.availability_zones[count.index]
  map_public_ip_on_launch = true
  tags = {
    Name = "${var.project_name}-${var.environment}-public-alb-subnet"
  }
}


resource "aws_subnet" "web_tier_public" {
  count                   = length(var.web_tier_public_subnet_cidrs)
  vpc_id                  = aws_vpc.t3_arch.id
  cidr_block              = var.web_tier_public_subnet_cidrs[count.index]
  availability_zone       = var.availability_zones[count.index]
  map_public_ip_on_launch = true
  tags = {
    Name = "${var.project_name}-${var.environment}-web-tier-public-subnet"
  }
}

resource "aws_subnet" "private_app" {
  count                   = length(var.private_app_subnet_cidrs)
  vpc_id                  = aws_vpc.t3_arch.id
  cidr_block              = var.private_app_subnet_cidrs[count.index]
  availability_zone       = var.availability_zones[count.index]
  map_public_ip_on_launch = false
  tags = {
    Name = "${var.project_name}-${var.environment}-private-app-subnet"
  }
}


resource "aws_subnet" "db_private" {
  count                   = length(var.database_subnet_cidrs)
  vpc_id                  = aws_vpc.t3_arch.id
  cidr_block              = var.database_subnet_cidrs[count.index]
  availability_zone       = var.availability_zones[count.index]
  map_public_ip_on_launch = false
  tags = {
    Name = "${var.project_name}-${var.environment}-private-db-subnet"
  }
}



