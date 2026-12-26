variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "default_route_table_id" {
  description = "Default route table ID"
  type        = string
}

variable "subnet_cidr_block" {
  description = "Public subnet CIDR"
  type        = string
}

variable "availability_zone" {
  description = "Subnet Availability Zone"
  type        = string
}

variable "env_prefix" {
  description = "Environment naming prefix"
  type        = string
}

variable "common_tags" {
  description = "Common tags for resources"
  type        = map(string)
}