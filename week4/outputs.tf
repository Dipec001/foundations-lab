output "vpc_id" {
    description = "the id of the vpc"
    value = module.vpc.vpc_id
}

output "pub_subnet_ids" {
    description = "the id of the public subnets"
    value = module.vpc.pub_subnet_ids
}

output "priv_subnet_ids" {
    description = "the id of the private subnets"
    value = module.vpc.priv_subnet_ids
}

output "api_security_group_id" {
    description = "the ids api security groups"
    value = module.vpc.api_security_group_id
}

output "rds_security_group_id" {
    description = "the ids rds security groups"
    value = module.vpc.rds_security_group_id
}


output "aws_db_subnet_group_id" {
    description = "the db subnet group"
    value = module.vpc.aws_db_subnet_group_id
}