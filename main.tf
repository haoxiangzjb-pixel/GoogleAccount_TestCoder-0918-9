# Configuración de proveedor de AWS (ejemplo)
provider "aws" {
  region = "us-east-1"
}

# Creamos una instancia EC2 de ejemplo para obtener su IP pública
resource "aws_instance" "example" {
  ami           = "ami-0c55b159cbfafe1d0" # Amazon Linux 2 AMI (us-east-1)
  instance_type = "t2.micro"
  
  tags = {
    Name = "example-instance"
  }
}

# Definición de la salida para la IP pública
output "public_ip" {
  value = aws_instance.example.public_ip
  description = "IP pública de la instancia"
}

# Generamos un nombre de archivo aleatorio
resource "random_string" "filename" {
  length  = 10
  special = false
  upper   = false
}

# Guardamos la IP pública en un archivo con nombre aleatorio
resource "local_file" "public_ip_file" {
  content  = aws_instance.example.public_ip
  filename = "${random_string.filename.result}.txt"
}