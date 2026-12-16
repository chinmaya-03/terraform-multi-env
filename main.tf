# dev infrastructure
module "dev-infra" {
  source         = "./infra-app"
  env            = "dev"
  bucket_name    = "chinmaya-infra-app-2026-unique"
  instance_count = 1
  instance_type  = "t3.micro"
  ec2_ami_id     = "ami-064e9f551eeaee19a"
  hash_key       = "studentID"
  my_ip          = var.my_ip
}

# staging infrastructure
module "stg-infra" {
  source         = "./infra-app"
  env            = "stg"
  bucket_name    = "chinmaya-infra-app-2026-unique"
  instance_count = 1
  instance_type  = "t3.micro"
  ec2_ami_id     = "ami-064e9f551eeaee19a"
  hash_key       = "studentID"
  my_ip          = var.my_ip
}

# production infrastructure
module "prod-infra" {
  source         = "./infra-app"
  env            = "prod"
  bucket_name    = "chinmaya-infra-app-2026-unique"
  instance_count = 2
  instance_type  = "t3.micro"
  ec2_ami_id     = "ami-064e9f551eeaee19a"
  hash_key       = "studentID"
  my_ip          = var.my_ip
}
