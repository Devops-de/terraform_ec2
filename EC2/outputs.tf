output "instance_private_ip" {
    description = "Private IP of EC2 Instance"
    value = aws_instance.ec2.private_ip
}

output "instance_id" {
    description = "EC2 Instance ID"
    value = aws_instance.ec2.id
}