module "ec2" {
  source             = "../"
  ami                = "ami-0e86e20dae9224db8"
  instance_type      = "t2.micro"
  subnet_id          = "subnet-xxxxxxxx"
  security_group_ids = ["sg-xxxxxxxx"]
  name_prefix        = "AUY1105-rojas"
}

output "instance_id" {
  value = module.ec2.instance_id
}

output "instance_ip" {
  value = module.ec2.instance_ip
}