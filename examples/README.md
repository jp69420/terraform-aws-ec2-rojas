# Ejemplo de uso - terraform-aws-ec2-rojas

## Descripción
Este ejemplo muestra cómo utilizar el módulo terraform-aws-ec2-rojas
para crear una instancia EC2 en AWS.

## Requisitos
- Terraform >= 1.0.0
- Credenciales de AWS configuradas
- Una subnet y security group existentes

## Cómo usar este ejemplo

1. Clona el repositorio
2. Entra a la carpeta examples
3. Ejecuta los siguientes comandos:

```bash
terraform init
terraform plan
terraform apply
```

## Lo que se creará
- Una instancia EC2 t2.micro con Amazon Linux