#key pair(login)
resource "aws_key_pair" "my_key" {
  key_name   = "${var.env}-infra-app-key"
  public_key = file("${path.module}/terra-ec2-key.pub")

  tags = {
    Environment = var.env
  }
}

#vpc & security group
data "aws_vpc" "default" {
  default = true
}

resource "aws_security_group" "my_security_group" {
  name        = "${var.env}-infra-app-sg"
  description = "this will add a TF generated security group"
  vpc_id      = data.aws_vpc.default.id #interpolation

  #inbound rule
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.my_ip]
    description = "allowing ssh traffic"
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "allowing http traffic"
  }

  #outbound rule
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1" #equal to all protocols
    cidr_blocks = ["0.0.0.0/0"]
    description = "allowing all outbound traffic"
  }

  tags = {
    Name        = "${var.env}-infra-app-sg"
    Environment = var.env
  }
}

#ec2 instance
resource "aws_instance" "my_instance" {
  count = var.instance_count

  depends_on      = [aws_security_group.my_security_group, aws_key_pair.my_key] #meta argument
  key_name        = aws_key_pair.my_key.key_name
  security_groups = [aws_security_group.my_security_group.name]
  instance_type   = var.instance_type
  ami             = var.ec2_ami_id #ubuntu 24.04 LTS
  user_data       = templatefile("${path.module}/install_nginx.sh", { env = var.env })

  #recreate the instance when install_nginx.sh changes
  user_data_replace_on_change = true

  root_block_device {
    volume_size = var.env == "prod" ? 20 : 10
    volume_type = "gp3"
    encrypted   = true
  }

  tags = {
    Name        = "${var.env}-infra-app-instance"
    Environment = var.env
  }
}
