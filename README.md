# terraform-aws-ec2-rojas

## Descripción
Módulo de Terraform para la creación de instancias EC2 en AWS.

## Objetivos
- Crear una instancia EC2 con AMI y tipo de instancia configurables.
- Asociar la instancia a una subnet y security group existentes.

## Uso básico
```hcl
module "ec2" {
  source             = "github.com/TuUsuario/terraform-aws-ec2-rojas"
  ami                = "ami-0e86e20dae9224db8"
  instance_type      = "t2.micro"
  subnet_id          = "subnet-xxxxxxxx"
  security_group_ids = ["sg-xxxxxxxx"]
  name_prefix        = "AUY1105-rojas"
}
```

## Variables

| Nombre | Descripción | Tipo | Default |
|--------|-------------|------|---------|
| ami | ID de la AMI para la instancia | string | ami-0e86e20dae9224db8 |
| instance_type | Tipo de instancia EC2 | string | t2.micro |
| subnet_id | ID de la subnet | string | - |
| security_group_ids | Lista de IDs de security groups | list(string) | - |
| name_prefix | Prefijo para nombrar recursos | string | AUY1105-rojas |

## Outputs

| Nombre | Descripción |
|--------|-------------|
| instance_id | ID de la instancia EC2 creada |
| instance_ip | IP privada de la instancia EC2 |

## Dependencias
- Terraform >= 1.0.0
- AWS Provider ~> 5.0
- Credenciales AWS configuradas con permisos para EC2
- **Requiere outputs del módulo terraform-aws-vpc-rojas:**
  - `subnet_ids` - ID de la subnet donde se desplegará la instancia
  - `security_group_id` - ID del security group asociado a la instancia

## Recursos creados
- `aws_instance` - Instancia EC2 con AMI y tipo configurables