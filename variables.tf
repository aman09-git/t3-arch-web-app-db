variable "aws_region" {
  description = "AWS Region"
  type        = string
}

variable "project_name" {
  description = "t3_arch_project"
  type        = string
}

variable "environment" {
  description = "Environment Name"
  type        = string
}

variable "public_subnet_cidrs" {
  description = "List of CIDR blocks for public subnets"
  type        = list(string)
}


variable "database_subnet_cidrs" {
  description = "List of CIDR blocks for database subnets"
  type        = list(string)
}

variable "web_tier_public_subnet_cidrs" {
  description = "List of CIDR blocks for web tier public subnets"
  type        = list(string)
}


variable "availability_zones" {
  description = "List of availability zones to use for subnets"
  type        = list(string)
}

variable "vpc_cidr_block" {
  description = "CIDR block for the VPC"
  type        = string
}

// ...existing code...
variable "ami_id" {
  description = "AMI ID for EC2 instances"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}
// ...existing code...


variable "db_name" {
  description = "Database Name"
  type        = string
}

variable "db_username" {
  description = "Database Username"
  type        = string
}

variable "db_password" {
  description = "Database Password"
  type        = string
  sensitive   = true
}

variable "domain_name" {
  description = "Base domain name for Route 53 records"
  type        = string
}

variable "notification_email" {
  description = "Email address for SNS notifications"
  type        = string

}

variable "key_name" {
  type = string
}

variable "private_app_subnet_cidrs" {
  type = list(string)
}
