variable "ec2_instance_type" {
  type        = string
  default     = "t3.micro"
}

variable "ec2_root_volume_size" {
  type        = number
  default     = 16
}

variable "ec2_ami_id" {
  type        = string
  default     = "ami-0af7e19d7f4a36103"
}


