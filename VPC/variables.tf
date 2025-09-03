variable "env" {
  type = string
}

variable "aws_region" {
  type = string
}

variable "vpc_cidr_block" {
  type = string
}

variable "public_subnet_cidr_block" {
  type = list(string)
}

variable "private_subnet_01_cidr_block" {
  type = list(string)
}

variable "private_subnet_02_cidr_block" {
  type = list(string)
}

variable "zone_name" {
  type = list(string)
  default = ["a","b","c"]
}

variable "sg_name" {
  type = string
}
