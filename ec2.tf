#key Pair (login)

resource aws_key_pair mykey {
  key_name   = "terra-key-ec2"
  public_key = file("terra-key-ec2.pub")
}

#VPC & Security Group

resource aws_default_vpc default {
    tags = {
        Name = "DefaultVPC"
    }
}

resource aws_security_group my_sg {
    name        = "my-security-group"
    description = "Allow SSH and HTTP traffic" 
    vpc_id      = aws_default_vpc.default.id                      #interpolation syntax to get the default VPC ID

    #inbound rule

    ingress {
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "Allow SSH from anywhere"
    }
    ingress {
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "Allow HTTP from anywhere"
    }

    #outbound rule

    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"                                  #all protocols
        cidr_blocks = ["0.0.0.0/0"] 
        description = "Allow all outbound traffic"
    }
}


# EC2 Instance

resource "aws_instance" "my_instance" {
    ami             = var.ec2_ami_id                           #RHEL 9 AMI ID for ap-south-1 region
    security_groups = [aws_security_group.my_sg.name]        #associate the security group
    key_name      = aws_key_pair.mykey.key_name              #associate the key pair
    instance_type = var.ec2_instance_type                    #free tier eligible instance type
    user_data    = file("install_apache.sh")                 #script to install Apache on launch

    root_block_device {
        volume_size = var.ec2_root_volume_size               #size in GB
        volume_type = "gp3"                                  #general purpose SSD
    }
    tags = {
        Name = "MyEC2Instance"
    }
}