/*
resource "aws_ami_copy" "ami" {
  name              = "${var.env}-elasticsearch_Manual"
  description       = "A copy of ami-02cdafbb3b863d43a"
  source_ami_id     = "ami-02cdafbb3b863d43a"
  source_ami_region = "ap-south-1"
  encrypted = true

  tags = {
    Environment = "${var.env}"
  }
}
*/

resource "aws_iam_instance_profile" "bastion" {
  name = "bastion_${var.env}_instance_profile"
  role = var.ec2_role
}



data "aws_ssm_parameter" "ami_id" { #get the value of ami id from paramstore
  name = var.ami_bastion_param_name
}
resource "aws_instance" "ec2" {
  //ami = "${aws_ami_copy.ami.id}"
  # disable_api_termination = "true"
  # ami = var.ami_id
  ami           = data.aws_ssm_parameter.ami_id.value
  instance_type = var.instance_type
  # VPC
  subnet_id = var.subnet_id
  # Security Group
  vpc_security_group_ids = concat(var.splunk_security_group_ids, [aws_security_group.ec2_sg.id])
  # the Public SSH key
  key_name = var.key_name

  iam_instance_profile = aws_iam_instance_profile.bastion.name

  tags = {
    Name               = "${var.ec2_name}"
    "Owner email ID"   = "s.pramod.shah@accenture.com"
    "Environment"      = "${var.env}"
    "Backup Frequency" = "Weekly"
    "Patch Group"      = var.is_full_patching_required ? "${var.env}-servers-full" : "${var.env}-servers"
    "patch-target"     = var.os == "linux" || var.os == "ubuntu" ? "linux-target" : "windows-target"
    //"Monitoring"       = "Dynatrace"
    STAGE              = "${var.env}"
  }
  user_data = var.user_data
  /*
    depends_on = [
      aws_ami_copy.ami
    ]
    */
}