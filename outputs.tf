output "instance_id" {
  description = "ID de la instancia EC2 creada"
  value       = aws_instance.this.id
}

output "instance_ip" {
  description = "IP privada de la instancia EC2"
  value       = aws_instance.this.private_ip
}