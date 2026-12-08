# Configuracion del proveedor de AWS
provider "aws" {
  region = "us-east-1"
}

# Crear el security group EC2
resource "aws_security_group" "mi-sg-ec2" {

  name = "mi-security-group-terraform"
  description = "security group para instancia de terraform"
  vpc_id = "vpc-09b14f4b1df091d8b"

  # Regla de entrada SSH
  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Regla de entrada HTTP desde ELB
  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    security_groups = [aws_security_group.mi-sg-elb.id]
  }

  # Regla de salida
  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Crear el security group ELB
resource "aws_security_group" "mi-sg-elb" {

  name = "mi-security-group-elb-terraform"
  description = "security group para ELB de terraform"
  vpc_id = "vpc-09b14f4b1df091d8b"

  # Regla de entrada HTTP
  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Regla de salida
  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Crear primera instancia EC2
resource "aws_instance" "mi_instancia_1" {

  ami = "AMI-DE-LINUX"
  instance_type = "t3.micro"
  key_name = "mi-primera-llaves-je"
  subnet_id = "SUBNET-DE-TU-VPC"

  tags = {
    Name = "MiInstanciaTerraform1"
  }

  vpc_security_group_ids = [aws_security_group.mi-sg-ec2.id]
}

# Crear segunda instancia EC2
resource "aws_instance" "mi_instancia_2" {

  ami = "AMI-DE-LINUX"
  instance_type = "t3.micro"
  key_name = "mi-primera-llaves-je"
  subnet_id = "SUBNET-DE-TU-VPC"

  tags = {
    Name = "MiInstanciaTerraform2"
  }

  vpc_security_group_ids = [aws_security_group.mi-sg-ec2.id]
}

# Crear tercera instancia EC2
resource "aws_instance" "mi_instancia_3" {

  ami = "AMI-DE-LINUX"
  instance_type = "t3.micro"
  key_name = "mi-primera-llaves-je"
  subnet_id = "SUBNET-DE-TU-VPC"

  tags = {
    Name = "MiInstanciaTerraform3"
  }

  vpc_security_group_ids = [aws_security_group.mi-sg-ec2.id]
}