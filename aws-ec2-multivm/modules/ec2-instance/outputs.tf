output "instance_ids" {
    value = aws_instance.virtual_machine[*].ids
    description = "List of EC2 instance ids"
}

output "instance_arns" {
    value = aws_instance.virtual_machine[*].arn
    description = "List of ARNs of virtual machine created"
}

output "public_ips" {
    value = aws_instance.virtual_machine[*].public_ip
    description = "List of EC2 instance public IP addresses"
}