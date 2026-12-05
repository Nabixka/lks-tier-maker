output "sg_lambda_id" {
  description = "Security Group ID untuk Lambda (Virginia)"
  value       = module.sg_lambda.security_id
}

output "sg_rds_id" {
  description = "Security Group ID untuk RDS"
  value       = module.sg_rds.security_id
}

output "sg_alb_virginia_id" {
  description = "Security Group ID untuk ALB Virginia"
  value       = module.sg_alb_virginia.security_id
}

output "sg_ec2_virginia_id" {
  description = "Security Group ID untuk EC2 Virginia"
  value       = module.sg_ec2_virginia.security_id
}

output "sg_alb_oregon_id" {
  description = "Security Group ID untuk ALB Oregon"
  value       = module.sg_alb_oregon.security_id
}

output "sg_ec2_oregon_id" {
  description = "Security Group ID untuk EC2 Oregon"
  value       = module.sg_ec2_oregon.security_id
}