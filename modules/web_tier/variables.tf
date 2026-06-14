variable "project_name" {
  description = "Project Name"
  type        = string
}

variable "environment" {
  description = "Environment"
  type        = string
}

variable "instance_type" {
  description = "EC2 Instance Type"
  type        = string
  default     = "t2.micro"
}

variable "ami_id" {
  description = "AMI ID"
  type        = string
}

variable "private_app_subnet_ids" {
  description = "Private App Subnet IDs"
  type        = list(string)
}

variable "app_sg_id" {
  description = "Application Security Group ID"
  type        = string
}

variable "web_sg_id" {
  type = string
}

variable "target_group_arn" {
  description = "ALB Target Group ARN"
  type        = string
}

variable "min_size" {
  description = "Minimum number of instances in the Auto Scaling group"
  type        = number
  default     = 1
}

variable "max_size" {
  description = "Maximum number of instances in the Auto Scaling group"
  type        = number
  default     = 3
}

variable "desired_capacity" {
  description = "Desired number of instances in the Auto Scaling group"
  type        = number
  default     = 2
}

variable "instance_profile_name" {
  type = string
}

variable "key_name" {
  description = "EC2 Key Pair Name"
}

// ...existing code...
variable "web_tier_public_subnet_ids" {
  description = "List of public subnet IDs for the web tier (used by the ASG)"
  type        = list(string)
}


variable "internal_alb_dns_name" {
  description = "Internal ALB DNS Name"
  type        = string
}
