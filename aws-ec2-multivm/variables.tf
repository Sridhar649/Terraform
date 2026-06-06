variable "region" {
  description = "The region of the aws provider"
  type        = string
  default = "us-east-1"
}

variable "access_key" {
  description = "The region of the aws provider"
  type        = string
  default = ""
}

variable "access_secret_key" {
  description = "The region of the aws provider"
  type        = string
  default = ""
}

variable "ec2_instance_config" {
  description = "Configuration of the EC2 instances to be created"
  type = map(object({
    instance_count = optional(number,1)
    ami_id = string
    instance_type = optional(string, "t3.micro")
    availability_zone = string
    key_name = string
    enable_detailed_monitoring = optional(bool, false)
    vpc_security_group_ids  = list(string)
    tags = map(string)
  }))
}