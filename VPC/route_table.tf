resource "aws_route_table" "public-crt" {
  vpc_id = "${aws_vpc.main-vpc.id}"

  route {
      cidr_block = "0.0.0.0/0"
      gateway_id = aws_internet_gateway.main-igw.id
    }

  tags = {
    "Name" = "${var.env}-public-crt"
    "Owner email ID" = "raipankajrai74@gmail.com"
    Environment = "${var.env}"
    STAGE = "${var.env}"
  }
}

resource "aws_route_table_association" "crta-public-subnet"{
    count = "${length(var.public_subnet_cidr_block)}"
    subnet_id = "${element(aws_subnet.public_subnet.*.id, count.index)}"
    route_table_id = aws_route_table.public-crt.id
}

resource "aws_main_route_table_association" "main_rt" {
  vpc_id         = "${aws_vpc.main-vpc.id}"
  route_table_id = aws_route_table.public-crt.id
}

resource "aws_route_table" "private-crt-01" {
  vpc_id = "${aws_vpc.main-vpc.id}"

  route {
      cidr_block = "0.0.0.0/0"
      nat_gateway_id = aws_nat_gateway.nat_gateway_01.id
    }

  tags = {
    "Name" = "${var.env}-private-crt-01"
    "Owner email ID" = "raipankajrai74@gmail.com"
    Environment = "${var.env}"
    STAGE = "${var.env}"
  }
  
}

resource "aws_route_table_association" "crta-private-subnet-01-AZ1"{
    //count = "${length(var.private_subnet_01_cidr_block)}"
    //subnet_id = "${element(aws_subnet.private_subnet_01.*.id, count.index)}"
    subnet_id = aws_subnet.private_subnet_01[0].id
    route_table_id = aws_route_table.private-crt-01.id
}

resource "aws_route_table_association" "crta-private-subnet-02-AZ1"{
    subnet_id = aws_subnet.private_subnet_02[0].id
    route_table_id = aws_route_table.private-crt-01.id
}

resource "aws_route_table" "private-crt-02" {
  vpc_id = "${aws_vpc.main-vpc.id}"

  route {
      cidr_block = "0.0.0.0/0"
      nat_gateway_id = aws_nat_gateway.nat_gateway_02.id
    }

  tags = {
    "Name" = "${var.env}-private-crt-02"
    "Owner email ID" = "raipankajrai74@gmail.com"
    Environment = "${var.env}"
    STAGE = "${var.env}"
  }
}

resource "aws_route_table_association" "crta-private-subnet-01-AZ2"{
    //count = "${length(var.private_subnet_02_cidr_block)}"
    //subnet_id = "${element(aws_subnet.private_subnet_02.*.id, count.index)}"
    subnet_id = aws_subnet.private_subnet_01[1].id
    route_table_id = aws_route_table.private-crt-02.id
}

resource "aws_route_table_association" "crta-private-subnet-02-AZ2"{
    subnet_id = aws_subnet.private_subnet_02[1].id
    route_table_id = aws_route_table.private-crt-02.id
}

resource "aws_route_table_association" "crta-private-subnet-01-AZ3"{
    subnet_id = aws_subnet.private_subnet_01[2].id
    route_table_id = aws_route_table.private-crt-02.id
}

resource "aws_route_table_association" "crta-private-subnet-02-AZ3"{
    subnet_id = aws_subnet.private_subnet_02[2].id
    route_table_id = aws_route_table.private-crt-02.id
}