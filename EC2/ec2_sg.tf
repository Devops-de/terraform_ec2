resource "aws_security_group" "ec2_sg" {
    name = var.sg_name
    vpc_id = var.vpc_id
    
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
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = [var.vpc_cidr_block]
    }
    
    egress {
        from_port = 3389
        to_port = 3389
        protocol = "tcp"
        cidr_blocks = [var.vpc_cidr_block]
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
        cidr_blocks = [var.vpc_cidr_block]
    }


    tags = {
        Name = var.sg_name
        "Owner email ID" = "raipankajrai74@gmail.com"    
	    Environment = "${var.env}"
        STAGE = "${var.env}"
    }
}