
provider "aws" {
  region = "us-west-2"
}

resource "aws_security_group" "allow_22" {
  name = "allow_22"
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port   = 0
    to_port     = 65535
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
data "aws_ami" "lab_ami" {
  most_recent = true
  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.6.20250218.2-kernel-6.1-x86_64"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_instance" "MyEc2" {
  ami           = data.aws_ami.lab_ami.id
  instance_type = "t2.micro"
  key_name               = "Abhijit-keyPair-west"
  vpc_security_group_ids = [aws_security_group.allow_22.id]

  tags = {
    name = "Ami_EC2"
  }

  provisioner "file" {
    source      = "Readme.txt"
    destination = "/home/ec2-user/Readme.txt"
  }
  provisioner "local-exec" {
    when    = create
    command = "echo The server ip address is ${self.private_ip} > myec2ip.yml"
  }
  connection {
    type        = "ssh"
    user        = "ec2-user"
    private_key = file("Abhijit-keyPair-west.pem")
    host        = self.public_ip
  }
  provisioner "remote-exec" {
    inline = [
      "echo ${self.public_ip} >> /home/ec2-user/public_ips.txt",
      "sudo yum install nginx -y",
      "sudo systemctl start nginx"
    ]
  }
}

