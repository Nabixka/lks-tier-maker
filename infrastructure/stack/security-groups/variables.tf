variable "aws_region_1" {
    description = "AWS Region 1"
    type        = string
    default     = "us-east-1"
}

variable "aws_region_2" {
    description = "AWS Region 2"
    type        = string
    default     = "us-west-2"
}

variable "sg_lambda" {
    description = "SG Lambda Name"
    type        = string
    default     = "lks-sg-lambda"
}

variable "sg_lambda_description" {
    description = "SG Lambda description"
    type        = string
    default     = "SG For Lambda"
}

variable "sg_rds_name" {
    description = "SG RDS Name"
    type        = string
    default     = "lks-sg-rds"
}

variable "sg_rds_description" {
    description = "SG RDS description"
    type        = string
    default     = "SG For RDS"
}

variable "sg_alb_virginia_name" {
    description = "SG ALB Virginia Name"
    type        = string
    default     = "lks-sg-alb-virginia"
}

variable "sg_alb_virginia_description" {
    description = "SG ALB Virginia description"
    type        = string
    default     = "SG For ALB Virginia"
}

variable "sg_ec2_virginia_name" {
    description = "SG EC2 Virginia Name"
    type        = string
    default     = "lks-sg-ec2-virginia"
}

variable "sg_ec2_virginia_description" {
    description = "SG EC2 Virginia description"
    type        = string
    default     = "SG For EC2 Virginia"
}

variable "sg_alb_oregon_name" {
    description = "SG ALB oregon Name"
    type        = string
    default     = "lks-sg-alb-oregon"
}

variable "sg_alb_oregon_description" {
    description = "SG ALB oregon description"
    type        = string
    default     = "SG For ALB oregon"
}

variable "sg_ec2_oregon_name" {
    description = "SG EC2 oregon Name"
    type        = string
    default     = "lks-sg-ec2-oregon"
}

variable "sg_ec2_oregon_description" {
    description = "SG EC2 oregon description"
    type        = string
    default     = "SG For EC2 oregon"
}