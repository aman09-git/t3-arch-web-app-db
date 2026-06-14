variable "domain_name" {
  description = "Root domain name"
  type        = string
}

variable "subdomain" {
  description = "Environment subdomain"
  type        = string
}

variable "alb_dns_name" {
  description = "ALB DNS Name"
  type        = string
}

variable "alb_zone_id" {
  description = "ALB Hosted Zone ID"
  type        = string
}

variable "project_name" {
  description = "Project Name"
  type        = string
}

variable "environment" {
  description = "Environment"
  type        = string
}
