variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "backend_subnet_ids" {
  type = list(string)
}

variable "internal_alb_sg_id" {
  type = string
}
