output "vpc_id" {
  description = "The ID of the VPC"
  value = "${aws_vpc.main-vpc.id}"
}

output "vpc_cidr_block" {
  description = "The ID of the VPC"
  value = "${aws_vpc.main-vpc.cidr_block}"
}

output "public_subnet_ids" {
  description = "The Public Subnet IDs"
  value = "${aws_subnet.public_subnet.*.id}"
}

output "private_subnet_01_ids" {
  description = "The Private Subnet IDs"
  value = "${aws_subnet.private_subnet_01.*.id}"
}

output "private_subnet_02_ids" {
  description = "The Private Subnet IDs"
  value = "${aws_subnet.private_subnet_02.*.id}"
} 

output "vpc_endpoint_sg_id" { 
  value = aws_security_group.vpc_endpoint_sg.id
}

output "public_subnet_cidrs" {
  description = "The Public Subnet CIDRs"
  value = "${aws_subnet.public_subnet.*.cidr_block}"
}

output "private_subnet_01_cidrs" {
  description = "The Private Subnet CIDRs"
  value = "${aws_subnet.private_subnet_01.*.cidr_block}"
}

output "private_subnet_02_cidrs" {
  description = "The Private Subnet CIDRs"
  value = "${aws_subnet.private_subnet_02.*.cidr_block}"
} 
