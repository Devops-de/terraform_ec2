resource "aws_security_group" "client_vpn_sg" {
    name = "${var.env}-Client-VPN_SG"
    vpc_id = aws_vpc.main-vpc.id
    
    egress {
        from_port = 443
        to_port = 443
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    egress {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    egress {
        from_port = 0
        to_port = 0
        protocol = -1
        cidr_blocks = [aws_vpc.main-vpc.cidr_block]
    }
    
    //If you do not add this rule, you can not reach the NGINX  
    ingress {
        from_port = 443
        to_port = 443
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    
    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = [aws_vpc.main-vpc.cidr_block]
    }


    tags = {
        Name = var.sg_name
        "Owner email ID" = "raipankajrai74@gmail.com"    
	    Environment = "${var.env}"
        STAGE = "${var.env}"
    }
}