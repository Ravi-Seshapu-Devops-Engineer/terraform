resource "aws_instance" "example" {
  ami           = var.ami_id
  instance_type = var.environment == "prod" ? "t3.micro" : "t3.small"
  vpc_security_group_ids = [aws_security_group.allow_tls.id]

  tags = {
    Name = "terraform"
    project = "Roboshop"
  }
}

resource "aws_security_group" "allow_tls" {
  name        = var.sg_name #this name is for aws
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