variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "vpc_cidr_block" {
  type = string
}

variable "public_subnet_cidrs" {
  description = "List of CIDR blocks for public subnets"
  default     = ["10.0.1.0/24"]
  type        = list(string)
}

variable "web_tier_public_subnet_cidrs" {
  description = "List of CIDR blocks for web tier public subnets"
  default     = ["10.1.0.0/24"]
  type        = list(string)
}


variable "private_app_subnet_cidrs" {
  description = "List of CIDR blocks for backend private subnets"
  default     = ["10.1.1.0/24", "10.1.2.0/24"]
  type        = list(string)
}

variable "database_subnet_cidrs" {
  description = "List of CIDR blocks for private subnets hosting databases"
  default     = ["10.0.4.0/24", "10.0.5.0/24"]
  type        = list(string)
}

variable "availability_zones" {
  description = "List of availability zones"
  default     = ["us-east-1a", "us-east-1b", "us-east-1c"]
  type        = list(string)
}


