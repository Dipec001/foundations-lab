output "vpc_id" {
    description = "the id of the vpc"
    value = aws_vpc.main.id
}

output "pub_subnet_ids" {
    description = "the id of the public subnets"
    value = aws_subnet.public[*].id
}

output "priv_subnet_ids" {
    description = "the id of the private subnets"
    value = aws_subnet.private[*].id
}

output "api_security_group_id" {
    description = "the ids api security groups"
    value = aws_security_group.api.id
}

output "rds_security_group_id" {
    description = "the ids rds security groups"
    value = aws_security_group.rds_sg.id
}


output "aws_db_subnet_group_id" {
    description = "the db subnet group"
    value = aws_db_subnet_group.default[*].id
}