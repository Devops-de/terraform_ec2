data "aws_availability_zones" "available" {}
resource "aws_vpc" "main-vpc" {
    cidr_block = var.vpc_cidr_block
    enable_dns_support = "true" #gives you an internal domain name
    enable_dns_hostnames = "true" #gives you an internal host name
    enable_classiclink = "false"
    instance_tenancy = "default"    
    
    tags = {
        Name = "${var.env}-vpc"
        "Owner email ID" = "raipankajrai74@gmail.com",
        STAGE = "${var.env}",
        Environment = "${var.env}"
    }
}

resource "aws_subnet" "public_subnet" {
  //count = "${length(data.aws_availability_zones.available.names)}"
  count = "${length(var.public_subnet_cidr_block)}"
  vpc_id = "${aws_vpc.main-vpc.id}"
  cidr_block = var.public_subnet_cidr_block[count.index]
  availability_zone = "${data.aws_availability_zones.available.names[count.index]}"
  map_public_ip_on_launch = true
  tags = {
    //Name = "${var.env}-Public_Subnet-${1+count.index}"
    Name = "SUB-AFTP-EUW1-${var.zone_name[count.index]}-${var.env}-PUBLIC-01"
    "Owner email ID" = "raipankajrai74@gmail.com"
    Environment = "${var.env}"
    Tier = "Public-01"
    STAGE = "${var.env}"
  }
}

resource "aws_subnet" "private_subnet_01" {
  //count = "${length(data.aws_availability_zones.available.names)}"
  count = "${length(var.private_subnet_01_cidr_block)}"
  vpc_id = "${aws_vpc.main-vpc.id}"
  cidr_block = var.private_subnet_01_cidr_block[count.index]
  availability_zone= "${data.aws_availability_zones.available.names[count.index]}"
  map_public_ip_on_launch = false
  tags = {
    Name = "SUB-AFTP-EUW1-${var.zone_name[count.index]}-${var.env}-PRIVATE-01"
    "Owner email ID" = "raipankajrai74@gmail.com"
    Environment = "${var.env}"
    Tier = "Private-01"
    STAGE = "${var.env}"
  }
}

resource "aws_subnet" "private_subnet_02" {
  //count = "${length(data.aws_availability_zones.available.names)}"
  count = "${length(var.private_subnet_02_cidr_block)}"
  vpc_id = "${aws_vpc.main-vpc.id}"
  cidr_block = var.private_subnet_02_cidr_block[count.index]
  availability_zone= "${data.aws_availability_zones.available.names[count.index]}"
  map_public_ip_on_launch = false
  tags = {
    Name = "SUB-AFTP-EUW1-${var.zone_name[count.index]}-${var.env}-PRIVATE-02"
    "Owner email ID" = "raipankajrai74@gmail.com"
    Environment = "${var.env}"
    Tier = "Private-02"
    STAGE = "${var.env}"
  }
}

resource "aws_ssm_parameter" "private_subnets_1_parameters" {
  count = "${length(var.private_subnet_01_cidr_block)}"
  name  = "PrivateSubnet01${var.zone_name[count.index]}"
  type  = "String"
  //value = "${local.parameter_value_2}"
  value = aws_subnet.private_subnet_01[0].id

  tags = {
	  "Owner email ID" = "raipankajrai74@gmail.com"
	  Environment = "${var.env}"
    STAGE = "${var.env}"
  }
}