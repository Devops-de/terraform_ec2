resource "aws_internet_gateway" "main-igw" {
    vpc_id = "${aws_vpc.main-vpc.id}"
    tags = {
      Name = "${var.env}-igw"
      "Owner email ID" = "raipankajrai74@gmail.com"
      Environment = "${var.env}"
      STAGE = "${var.env}"
    }
}

resource "aws_eip" "nat_gateway_eip_01" {
    vpc = true

    tags = {
      Name = "${var.env}-eip_01"
      "Owner email ID" = "raipankajrai74@gmail.com"
      Environment = "${var.env}"
      STAGE = "${var.env}"
    }
}


resource "aws_eip" "nat_gateway_eip_02" {
    vpc = true

    tags = {
      Name = "${var.env}-eip_02"
      "Owner email ID" = "raipankajrai74@gmail.com"
      Environment = "${var.env}"
      STAGE = "${var.env}"
    }
}



resource "aws_nat_gateway" "nat_gateway_01" {
  depends_on = [
    aws_eip.nat_gateway_eip_01
  ]

  # Allocating the Elastic IP to the NAT Gateway!
  allocation_id = aws_eip.nat_gateway_eip_01.id
  
  # Associating it in the Public Subnet AZ1!
  subnet_id = "${aws_subnet.public_subnet[0].id}"
  tags = {
    Name = "${var.env}-nat_01"
    "Owner email ID" = "raipankajrai74@gmail.com"
    Environment = "${var.env}"
    STAGE = "${var.env}"
  }
}


resource "aws_nat_gateway" "nat_gateway_02" {
  depends_on = [
    aws_eip.nat_gateway_eip_02
  ]

  # Allocating the Elastic IP to the NAT Gateway!
  allocation_id = aws_eip.nat_gateway_eip_02.id
  
  # Associating it in the Public Subnet AZ2!
  subnet_id = "${aws_subnet.public_subnet[1].id}"
  tags = {
    Name = "${var.env}-nat_02"
    "Owner email ID" = "raipankajrai74@gmail.com"
    Environment = "${var.env}"
    STAGE = "${var.env}"
  }
}
