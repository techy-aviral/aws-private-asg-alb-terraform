variable "instance_type" {
  type = string
  default = "t3.micro"
}

variable "ami" {
  type = string
  default = "ami-0568459da9a19d176"
}

variable "subnet_id" {
  type = string
  
}
variable "vpc_security_group_ids" {
  type = list(string)
}

variable "aws_lb_target_group" {
  type = string
  
}

