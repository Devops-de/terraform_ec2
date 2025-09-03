module "vpc" {
  source                       = "./VPC"
  env                          = var.env
  aws_region                   = var.aws_region
  vpc_cidr_block               = var.vpc_cidr_block
  public_subnet_cidr_block     = var.public_subnet_cidr_block
  private_subnet_01_cidr_block = var.private_subnet-01_cidr_block
  private_subnet_02_cidr_block = var.private_subnet-02_cidr_block
  sg_name                      = "${var.env}-VPC-Endpoints_SG"
}

module "ec2-es" {
  source                    = "./EC2"
  env                       = var.env
  vpc_id                    = module.vpc.vpc_id
  subnet_id                 = module.vpc.private_subnet_01_ids[0]
  ami_id                    = "ami-03d6aecadaca825ee"
  instance_type             = "t3.medium"
  ec2_name                  = "${var.env}-ElasticSearch"
  key_name                  = "${var.env}-es-keypair"
  sg_name                   = "${var.env}-EC2-ES_SG"
  vpc_cidr_block            = module.vpc.vpc_cidr_block
 // ec2_role                  = "ACP-SSM-Instance-Role-${var.aws_account}-us-east-1"
  is_full_patching_required = false
  os                        = "linux"
}
