resource "aws_instance" "example" {
  ami           = var.ami_id # AMI ID from variables.tf
  # if dev run t3.micro otherwise run t3.small
  instance_type = var.environment == "dev" ? "t3.micro" : "t3.small"  
  vpc_security_group_ids = [ aws_security_group.sg_tf.id ]

  tags = var.ec2_tags
  
}

resource "aws_security_group" "sg_tf" { # this is for tf reference
  name        = var.sg_name
  description = var.sg_description
  egress {
    from_port        = var.sg_from_port
    to_port          = var.sg_to_port
    protocol         = "-1"
    cidr_blocks      = var.cidr_blocks
    ipv6_cidr_blocks = ["::/0"]
  }
  ingress {
    from_port        = var.sg_from_port
    to_port          = var.sg_to_port
    protocol         = "-1"
    cidr_blocks      = var.cidr_blocks
    ipv6_cidr_blocks = ["::/0"]
  }

  tags = var.sg_tags
}
