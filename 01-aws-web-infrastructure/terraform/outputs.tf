# Identificador da VPC
output "vpc_id" {
  description = "ID da VPC criada"
  value       = aws_vpc.main.id
}

# Identificador da instância EC2
output "instance_id" {
  description = "ID da instância EC2"
  value       = aws_instance.webserver.id
}

# Identificador da AMI utilizada
output "ami_id" {
  description = "ID da AMI utilizada na instância"
  value       = data.aws_ami.amazon_linux.id
}

# Endereço IPv4 público da instância
output "public_ip" {
  description = "Endereço IPv4 público da EC2"
  value       = aws_instance.webserver.public_ip
}

# Endereço de acesso à aplicação web
output "website_url" {
  description = "URL de acesso à aplicação WebGL Globe"
  value       = "http://${aws_instance.webserver.public_ip}"
}

# Comando para acesso SSH
output "ssh_command" {
  description = "Comando para acessar a instância via SSH"
  value       = "ssh -i ~/.ssh/aws-web-infrastructure ec2-user@${aws_instance.webserver.public_ip}"
}