variable "env" {
    type = string
}
variable "vpc_id" {
    type = string
}

variable "subnet_id" {
}


# variable "ami_id" {
#     type = string
# }

variable "ami_bastion_param_name" {
  type = string
#   default = "staging-Bastion-AMI"
}


variable "instance_type" {
    type = string
}

variable "ec2_name" {
    type = string
}

variable "key_name" {
    type = string
}


variable "ec2_role" {
    type = string
}


variable "sg_name" {
    type = string
}

variable "vpc_cidr_block" {
    type = string
}

variable "os" {
  type = string
  default = "linux"
}

variable "is_full_patching_required" {
  type = bool
  default = false
}

variable "splunk_security_group_ids" {
  type = list
}

 variable "user_data" {
     type = string
     default = ""
 }