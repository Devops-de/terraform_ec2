resource "aws_security_group" "vpc_endpoint_sg" {
    name = var.sg_name
    vpc_id = "${aws_vpc.main-vpc.id}"
    
    egress {
        from_port = 0
        to_port = 0
        protocol = -1
        cidr_blocks = ["${aws_vpc.main-vpc.cidr_block}"]
    }

    ingress {
        from_port = 0
        to_port = 0
        protocol = -1
        cidr_blocks =  ["${aws_vpc.main-vpc.cidr_block}"]
    }

    tags = {
        Name = var.sg_name
        "Owner email ID" = "raipankajrai74@gmail.com    
	    Environment = "${var.env}"
        STAGE = "${var.env}"
    }
}