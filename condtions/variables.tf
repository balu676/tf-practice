variable "environment" {
    description = "Environment for the EC2 instance."
    type        = string
    default     = "prd"
}
variable "ami_id" {
    description = "RHEL9 image to use for the EC2 instance."
    type        = string
    default     = "ami-0220d79f3f480ecf5" # Amazon Linux 2 AMI
  
}

variable "instance_type" {
    description = "EC2 instance type."
    type        = string
    default     = "t3.micro"
  
}
variable "ec2_tags" {
    description = "Tags to apply to the EC2 instance."
    type        = map(string)
    default     = {
        Name    = "ExampleInstance-tf"
        Project = "TerraformDemo"
        Terraform = "true"
        Environment = "Development"
    }
  
}
variable "sg_name" {
    description = "Name of the security group."
    type        = string
    default     = "tf_sg"
}
variable "sg_description" {
  default = "Allow TLS inbound traffic and all outbound traffic"
}

variable "sg_from_port" {
  type = number
  default = 0
}

variable "sg_to_port" {
  type = number
  default = 0
}

variable "cidr_blocks" {
  type = list
  default = ["0.0.0.0/0"]
}

variable "sg_tags" {
  type = map
  default = {
    Name = "allow-all-terraform"
    Project = "roboshop"
    Terraform = "true"
    Environment = "dev"
  }
}