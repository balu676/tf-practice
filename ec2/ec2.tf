resource "aws_instance" "example" {
  ami           = "ami-0220d79f3f480ecf5" # Amazon Linux 2 AMI
  instance_type = "t3.micro" # Instance type
  vpc_security_group_ids = [ aws_security_group.sg_tf.id ]

  tags = {
    Name = "ExampleInstance-tf"
    Project = "TerraformDemo"
  }
  
}

resource "aws_security_group" "sg_tf" { # this is for tf reference
  name        = "tf_sg" #this is for aws
  description = "Allow all TLS inbound traffic and all outbound traffic"
  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }
  ingress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

  tags = {
    Name = "SG-tf"
  }
}