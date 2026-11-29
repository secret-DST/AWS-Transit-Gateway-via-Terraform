variable "vpc_cidrs" {
  description = "cidr blocks for VPCs"
  type        = list(string)
}

variable "subnet_cidrs" {
  description = "cidr blocks for subnets"
  type        = list(string)
}

variable "all_traffic" {
  description = "cidr block for all traffic"
  type        = string
}

variable "subnet_azs" {
  description = "availability zones of subnets"
  type        = list(string)
}

variable "ami" {
  description = "ami of ubuntu instance"
  type        = string
}

variable "instance_type" {
  description = "instance type"
  type        = string
}

variable "key_name" {
  description = "name of key pair to access instance"
  type        = string
}