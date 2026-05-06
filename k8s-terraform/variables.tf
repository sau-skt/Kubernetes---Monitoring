variable "region" {
  default = "ap-south-1"
}

variable "instance_type" {
  default = "t3.medium"
}

variable "key_name" {
  description = "AWS key pair name"
}

variable "ami" {
  description = "Ubuntu 22.04 AMI"
}