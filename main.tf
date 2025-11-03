resource "aws_vpc" "slimteq_vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  tags = {
    Name = "dev-slimteq-vpc"
  }

}

# Create a Public Subnet
resource "aws_subnet" "slimteq_public_subnet" {
  vpc_id                  = aws_vpc.slimteq_vpc.id
  cidr_block              = "10.0.1.0/24"
  map_public_ip_on_launch = true
  availability_zone       = "us-east-1a"

  tags = {
    Name = "dev-slimteq-public-subnet"
  }

}

# Internet Gateway for the VPC
resource "aws_internet_gateway" "slimteq_internet_gateway" {
  vpc_id = aws_vpc.slimteq_vpc.id

  tags = {
    Name = "dev-slimteq-internet-gateway"
  }

}

# Route Table to route traffic from Public Subnet to Internet Gateway
resource "aws_route_table" "slimteq_public_route_table" {
  vpc_id = aws_vpc.slimteq_vpc.id

  tags = {
    Name = "dev-slimteq-public-route-table"
  }
}

# Create a route to the Internet Gateway
resource "aws_route" "slimteq_public_route" {
  route_table_id         = aws_route_table.slimteq_public_route_table.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.slimteq_internet_gateway.id

}

# Associate the Public Subnet with the Route Table
resource "aws_route_table_association" "slimteq_public_subnet_association" {
  subnet_id      = aws_subnet.slimteq_public_subnet.id
  route_table_id = aws_route_table.slimteq_public_route_table.id
}

# Security Group allowing SSH and HTTP access
resource "aws_security_group" "slimteq_security_group" {
  name   = "dev-slimteq-security-group"
  vpc_id = aws_vpc.slimteq_vpc.id

  tags = {
    Name = "dev-slimteq-security-group"
  }

  ingress {
    description = "Allow SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow web service"
    from_port   = 8085
    to_port     = 8085
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow web service"
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    description = "Allow web service"
    from_port   = 5000
    to_port     = 5000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

    ingress {
    description = "Allow web service"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

}

# AWS key pair
resource "aws_key_pair" "slimteq_terraformkey_pair" {
  key_name   = "dev-slimteq-terraformkey-pair"
  public_key = file("~/.ssh/terraformkey.pub")
}

# EC2 Instance
resource "aws_instance" "slimteq_ec2_instance" {
  instance_type          = "t2.micro"
  ami                    = data.aws_ami.ubuntu_server_ami.id
  key_name               = aws_key_pair.slimteq_terraformkey_pair.key_name
  vpc_security_group_ids = [aws_security_group.slimteq_security_group.id]
  subnet_id              = aws_subnet.slimteq_public_subnet.id
  user_data              = file("userdata.tpl")


  root_block_device {
    volume_size = 20
  }

  tags = {
    Name = "dev-slimteq-ec2-instance"
  }

  provisioner "local-exec" {
    command = templatefile("${var.host_os}-ssh-config.tpl", {
      #command = templatefile("windows-ssh-config.tpl", {
      hostname     = aws_instance.slimteq_ec2_instance.public_ip
      user         = "ubuntu"
      IdentityFile = "~/.ssh/terraformkey"
    })
    # interpreter = ["PowerShell", "-Command"]
    interpreter = var.host_os == "windows" ? ["PowerShell", "-Command"] : ["/bin/bash", "-c"]
  }

}



