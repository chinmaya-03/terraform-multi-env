# Terraform multi-environment AWS infrastructure

One reusable Terraform module, used to create **dev**, **stg** and **prod** on AWS.

Each environment gets EC2 running nginx, a security group, a key pair, an S3 bucket and a DynamoDB table.

| Environment | EC2 instances | Root disk |
|---|---|---|
| dev | 1 | 10 GB |
| stg | 1 | 10 GB |
| prod | 2 | 20 GB |

## Layout

| Path | Purpose |
|---|---|
| `main.tf` | Calls the module once per environment |
| `infra-app` | Module: key pair, security group, EC2, S3, DynamoDB |
| `outputs.tf` | Public IPs of each environment |

## Usage

Needs Terraform and AWS credentials (`aws configure`). Resources are created in `us-east-2`.

SSH is only allowed from your own IP. Create a `terraform.tfvars` file (ignored by git) with:

```
my_ip = "YOUR_PUBLIC_IP/32"
```

Then run:

```
terraform init
terraform plan
terraform apply
```

To create only one environment:

```
terraform apply -target=module.dev-infra
```

Open `http://<public_ip>` to see the nginx page.

## Clean up

```
terraform destroy
```

Empty the prod bucket first if it holds files.
