# Aktuelles Amazon Linux 2023 AMI fuer x86_64 in Frankfurt ermitteln
data "aws_ami" "amazon_linux_2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-kernel-*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# Startvorlage fuer die spaeteren EC2-Webserver
resource "aws_launch_template" "web" {
  name_prefix   = "alpinepulse-web-"
  description   = "Launch template for AlpinePulse Hello World web servers"
  image_id      = data.aws_ami.amazon_linux_2023.id
  instance_type = "t3.micro"

  vpc_security_group_ids = [
    aws_security_group.web.id
  ]

  user_data = filebase64("${path.module}/user_data.sh")

  tag_specifications {
    resource_type = "instance"

    tags = {
      Name = "alpinepulse-web-instance"
      Role = "Webserver"
    }
  }

  tag_specifications {
    resource_type = "volume"

    tags = {
      Name = "alpinepulse-web-volume"
      Role = "Webserver"
    }
  }

  tags = {
    Name = "alpinepulse-web-launch-template"
  }
}