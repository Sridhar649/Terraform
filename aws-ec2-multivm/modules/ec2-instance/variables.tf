variable "instance_count" {
  description = "Count of intances to be created"
  type = number
  default = 1
}

variable "ami_id" {
  description = "Name of the valid amazon machine image"
  type = string
}

variable "instance_type" {
  description = "Type of the EC2 instance"
  type = string
  default = "t3.micro"
}

variable "availability_zone" {
  description = "AWS availability zone to deploy the virtual machine"
  type = string
}

variable "subnet_id" {
  description = "subnet id where the virtual machine will be launched"
  type = string
}

variable "iam_instance_profile" {
  description = "Instance profile to be attached to virtual machine"
  type = string
}

variable "key_name" {
  description = "Name of the key-pair to be attached to virtual machine, in order to access the VM"
  type = string
}

variable "enable_detailed_monitoring" {
  description = "Monitoring for ec2 instance"
  type = bool
  default = false
}

variable "vpc_security_group_ids" {
  description = "List of the security group ids"
  type = list(string)
}

variable "tags" {
  description = "Tag for the ec2 instance"
  type = map(string)
  default = {}
}

