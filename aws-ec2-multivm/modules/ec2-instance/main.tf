resource "aws_instance" "virtual_machine" {
  count = var.instance_count
  ami   = var.ami_id
  instance_type = var.instance_type
  availability_zone = var.availability_zone
  subnet_id = var.subnet_id
  iam_instance_profile = var.iam_instance_profile
  key_name = var.key_name
  monitoring = var.enable_detailed_monitoring

  tags = merge(
    var.tags,
    {
        CreatedBy = "Terraform"
    }
  )

  vpc_security_group_ids = var.vpc_security_group_ids
}