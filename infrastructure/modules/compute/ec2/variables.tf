variable "ami" {
    description = "AMI Ubuntu"
    type        = string
    default     = "ami-01efcd02dec460269"
}

variable "instance_type" {
    description = "Instance Type"
    type        = string
    default     = "t3.micro"
}

variable "associate_public_ip_address" {
    description = "Associate Public IP"
    type        = bool
    default     = false
}

variable "source_dest_check" {
    description = "Source Dest Check"
    type        = bool
    default     = true
}

variable "subnet_id" {
    description = "Subnet Id"
    type        = string
}

variable "user_data_path" {
    description = "Path of user_data"
    type        = string
}

variable "ec2_name" {
    description = "EC2 Name"
    type        = string
}

variable "vpc_sg_id" {
    description = "Security Id"
    type        = list(string)
}