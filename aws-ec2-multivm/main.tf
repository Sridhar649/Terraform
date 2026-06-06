module "ec2-instance" {
    source = "./modules/ec2-instance"
    for_each = { for k, v in var.ec2_instance_config : k => v }

    key_name                = each.value.key_name
    vpc_security_group_ids  = each.value.vpc_security_group_ids
    iam_instance_profile    = each.value.iam_instance_profile
    ami_id                  = each.value.ami_id
    availability_zone       = each.value.availability_zone
    subnet_id               = each.value.subnet_id
}