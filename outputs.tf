output "dev_public_ip" {
  value = module.dev-infra.ec2_public_ip
}

output "stg_public_ip" {
  value = module.stg-infra.ec2_public_ip
}

output "prod_public_ip" {
  value = module.prod-infra.ec2_public_ip
}
