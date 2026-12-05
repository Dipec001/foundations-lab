# Week 4: Terraform

A VPC in `eu-west-1`, written as a local module.

## Layout

```
main.tf               S3 backend, provider (aws 6.74.0) and the call to the vpc module
outputs.tf            the module's outputs, exposed at the root
modules/vpc/
  main.tf             network, security groups, DB subnet group
  variables.tf        cidr_block (default 10.0.0.0/16), sub_az (list of zones)
  outputs.tf          VPC, subnet, security group and DB subnet group IDs
leetcode.md           problems, one-line pattern, complexity
```

## What the module creates

| Resource | Detail |
|---|---|
| VPC | `10.0.0.0/16` by default |
| Public subnets | One per zone, public IP on launch |
| Private subnets | One per zone, no public IP |
| Internet gateway and route table | `0.0.0.0/0` goes to the gateway; associated with the public subnets |
| `allow_api` security group | Inbound 443 from anywhere, all outbound |
| `rds_sg` security group | Inbound 5432 from `allow_api` only |
| DB subnet group | The private subnets |

## Run it

```bash
terraform init
terraform plan
terraform apply
terraform destroy
```

State lives in an S3 bucket (`week4/vpc/terraform.tfstate`) with lockfile locking, so the bucket must exist before `terraform init`. State files are not committed.
