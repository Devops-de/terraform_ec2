resource "aws_flow_log" "vpc-flowlog" {
  iam_role_arn    = aws_iam_role.iamrole.arn
  log_destination = aws_cloudwatch_log_group.log-group.arn
  traffic_type    = "ALL"
  vpc_id          = aws_vpc.main-vpc.id
}

resource "aws_cloudwatch_log_group" "log-group" {
  name = "/aws/vpc/${var.env}-vpc-flowlogs"
}

resource "aws_iam_role" "iamrole" {
  name = "${var.env}-vpc-flowlogs-role"

  assume_role_policy = <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "",
      "Effect": "Allow",
      "Principal": {
        "Service": "vpc-flow-logs.amazonaws.com"
      },
      "Action": "sts:AssumeRole"
    }
  ]
}
EOF
}

resource "aws_iam_role_policy" "iamrolepolicy" {
  name = "${var.env}-vpc-flowlogs-policy"
  role = aws_iam_role.iamrole.id

  policy = <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Action": [
        "logs:CreateLogGroup",
        "logs:CreateLogStream",
        "logs:PutLogEvents",
        "logs:DescribeLogGroups",
        "logs:DescribeLogStreams"
      ],
      "Effect": "Allow",
      "Resource": "*"
    }
  ]
}
EOF
}