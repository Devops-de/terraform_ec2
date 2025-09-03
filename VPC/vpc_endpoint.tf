resource "aws_vpc_endpoint" "s3" {
    vpc_id = "${aws_vpc.main-vpc.id}"
    service_name = "com.amazonaws.${var.aws_region}.s3"
    route_table_ids = ["${aws_route_table.private-crt-01.id}", "${aws_route_table.private-crt-02.id}"]
    policy = <<POLICY
{
	"Statement": [
		{
			"Action": "*",
			"Effect": "Allow",
			"Resource": "*",
			"Principal": "*"
		}
	]
}
POLICY
	
	tags = {
		Name = "${var.env}-s3_vpc_endpoint"
		"Owner email ID" = "raipankajrai74@gmail.com"
		Environment = "${var.env}"
		STAGE = "${var.env}"
	}
}

resource "aws_vpc_endpoint" "dynamodb" {
    vpc_id = "${aws_vpc.main-vpc.id}"
    service_name = "com.amazonaws.${var.aws_region}.dynamodb"
    route_table_ids = ["${aws_route_table.private-crt-01.id}", "${aws_route_table.private-crt-02.id}"]
    policy = <<POLICY
{
	"Statement": [
		{
			"Action": "*",
			"Effect": "Allow",
			"Resource": "*",
			"Principal": "*"
		}
	]
}
POLICY
	
	tags = {
		Name = "${var.env}-dynamodb_vpc_endpoint"
		"Owner email ID" = "raipankajrai74@gmail.com"
		Environment = "${var.env}"
		STAGE = "${var.env}"
	}
}

resource "aws_vpc_endpoint" "ec2" {
	vpc_id            = "${aws_vpc.main-vpc.id}"
	service_name      = "com.amazonaws.${var.aws_region}.ec2"
	vpc_endpoint_type = "Interface"
  
	subnet_ids        = "${aws_subnet.private_subnet_02.*.id}"

	security_group_ids = [ aws_security_group.vpc_endpoint_sg.id ]

	private_dns_enabled = false
  
	policy = <<POLICY
	{
		"Statement": [
			{
				"Action": "*",
				"Effect": "Allow",
				"Resource": "*",
				"Principal": "*"
			}
		]
	}
	POLICY
	
	tags = {
		Name = "${var.env}-ec2_vpc_endpoint"
		"Owner email ID" = "raipankajrai74@gmail.com"
		Environment = "${var.env}"
		STAGE = "${var.env}"
	}
}

resource "aws_vpc_endpoint" "ec2-messages" {
	vpc_id            = "${aws_vpc.main-vpc.id}"
	service_name      = "com.amazonaws.${var.aws_region}.ec2messages"
	vpc_endpoint_type = "Interface"
  
	subnet_ids        = "${aws_subnet.private_subnet_02.*.id}"

	security_group_ids = [ aws_security_group.vpc_endpoint_sg.id ]

	private_dns_enabled = false
  
	policy = <<POLICY
	{
		"Statement": [
			{
				"Action": "*",
				"Effect": "Allow",
				"Resource": "*",
				"Principal": "*"
			}
		]
	}
	POLICY
	
	tags = {
		Name = "${var.env}-ec2_messages_vpc_endpoint"
		"Owner email ID" = "raipankajrai74@gmail.com"
		Environment = "${var.env}"
		STAGE = "${var.env}"
	}
}

resource "aws_vpc_endpoint" "ssm" {
	vpc_id            = "${aws_vpc.main-vpc.id}"
	service_name      = "com.amazonaws.${var.aws_region}.ssm"
	vpc_endpoint_type = "Interface"
  
	subnet_ids        = "${aws_subnet.private_subnet_02.*.id}"

	security_group_ids = [ aws_security_group.vpc_endpoint_sg.id ]

	private_dns_enabled = false
  
	policy = <<POLICY
	{
		"Statement": [
			{
				"Action": "*",
				"Effect": "Allow",
				"Resource": "*",
				"Principal": "*"
			}
		]
	}
	POLICY
	
	tags = {
		Name = "${var.env}-ssm_vpc_endpoint"
		"Owner email ID" = "raipankajrai74@gmail.com"
		Environment = "${var.env}"
		STAGE = "${var.env}"
	}
}

resource "aws_vpc_endpoint" "ssm-messages" {
	vpc_id            = "${aws_vpc.main-vpc.id}"
	service_name      = "com.amazonaws.${var.aws_region}.ssmmessages"
	vpc_endpoint_type = "Interface"
  
	subnet_ids        = "${aws_subnet.private_subnet_02.*.id}"

	security_group_ids = [ aws_security_group.vpc_endpoint_sg.id ]

	private_dns_enabled = false
  
	policy = <<POLICY
	{
		"Statement": [
			{
				"Action": "*",
				"Effect": "Allow",
				"Resource": "*",
				"Principal": "*"
			}
		]
	}
	POLICY
	
	tags = {
		Name = "${var.env}-ssm_messages_vpc_endpoint"
		"Owner email ID" = "raipankajrai74@gmail.com"
		Environment = "${var.env}"
		STAGE = "${var.env}"
	}
}

resource "aws_vpc_endpoint" "sqs" {
	vpc_id            = "${aws_vpc.main-vpc.id}"
	service_name      = "com.amazonaws.${var.aws_region}.sqs"
	vpc_endpoint_type = "Interface"
  
	subnet_ids        = "${aws_subnet.private_subnet_02.*.id}"

	security_group_ids = [ aws_security_group.vpc_endpoint_sg.id ]

	private_dns_enabled = false
  
	policy = <<POLICY
	{
		"Statement": [
			{
				"Action": "*",
				"Effect": "Allow",
				"Resource": "*",
				"Principal": "*"
			}
		]
	}
	POLICY
	
	tags = {
		Name = "${var.env}-sqs_vpc_endpoint"
		"Owner email ID" = "raipankajrai74@gmail.com"
		Environment = "${var.env}"
		STAGE = "${var.env}"
	}
}

resource "aws_vpc_endpoint" "sns" {
	vpc_id            = "${aws_vpc.main-vpc.id}"
	service_name      = "com.amazonaws.${var.aws_region}.sns"
	vpc_endpoint_type = "Interface"
  
	subnet_ids        = "${aws_subnet.private_subnet_02.*.id}"

	security_group_ids = [ aws_security_group.vpc_endpoint_sg.id ]

	private_dns_enabled = false
  
	policy = <<POLICY
	{
		"Statement": [
			{
				"Action": "*",
				"Effect": "Allow",
				"Resource": "*",
				"Principal": "*"
			}
		]
	}
	POLICY
	
	tags = {
		Name = "${var.env}-sns_vpc_endpoint"
		"Owner email ID" = "raipankajrai74@gmail.com"
		Environment = "${var.env}"
		STAGE = "${var.env}"
	}
}

resource "aws_vpc_endpoint" "ses" {
	vpc_id            = "${aws_vpc.main-vpc.id}"
	service_name      = "com.amazonaws.${var.aws_region}.email-smtp"
	vpc_endpoint_type = "Interface"
  
	subnet_ids        = "${aws_subnet.private_subnet_02.*.id}"

	security_group_ids = [ aws_security_group.vpc_endpoint_sg.id ]

	private_dns_enabled = false
  
	policy = <<POLICY
	{
		"Statement": [
			{
				"Action": "*",
				"Effect": "Allow",
				"Resource": "*",
				"Principal": "*"
			}
		]
	}
	POLICY
	
	tags = {
		Name = "${var.env}-ses_vpc_endpoint"
		"Owner email ID" = "raipankajrai74@gmail.com"
		Environment = "${var.env}"
		STAGE = "${var.env}"
	}
}

