variable "vpc_id" {
  description = "VPC ID for security groups"
  type        = string
}

variable "env_prefix" {
  description = "Environment naming prefix"
  type        = string
}

variable "my_ip" {
  description = "Codespace public IPv4 address"
  type        = string
}

variable "common_tags" {
  description = "Common resource tags"
  type        = map(string)
}