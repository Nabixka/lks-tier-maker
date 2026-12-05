terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
	alias 	= "virginia"
	region  = var.aws_region_1
}

provider "aws" {
	alias   = "oregon"
	region  = var.aws_region_2
}

data "terraform_remote_state" "vpc" {
	backend = "local"
	config = {
		path = "../vpc/terraform.tfstate"
	}
}

locals {
  	lambda_ingress = [
    {
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      cidr_blocks = [data.terraform_remote_state.vpc.outputs.virginia_cidr_block]
    }
  	]

  	alb_virginia_ingress = [
    {
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    },
    {
      from_port   = 443
      to_port     = 443
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  	]

  	alb_oregon_ingress = [
    {
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      cidr_blocks = [data.terraform_remote_state.vpc.outputs.virginia_cidr_block]
    },
    {
      from_port   = 443
      to_port     = 443
      protocol    = "tcp"
      cidr_blocks = [data.terraform_remote_state.vpc.outputs.virginia_cidr_block]
    }
  	]

  	default_egress = [
    {
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_blocks = ["0.0.0.0/0"]
    }
  	]
}

locals {
  	rds_ingress = [
    {
      from_port   = 5432
      to_port     = 5432
      protocol    = "tcp"
      cidr_blocks = [data.terraform_remote_state.vpc.outputs.oregon_cidr_block]
    },
    {
      from_port         = 5432
      to_port           = 5432
      protocol          = "tcp"
      security_group_id = module.sg_lambda.security_id
    }
  	]

  	ec2_virginia_ingress = [
    {
      from_port         = 80
      to_port           = 80
      protocol          = "tcp"
      security_group_id = module.sg_alb_virginia.security_id
    }
  	]

  	ec2_oregon_ingress = [
    {
      from_port         = 3000
      to_port           = 3000
      protocol          = "tcp"
      security_group_id = module.sg_alb_oregon.security_id
    },
    {
      from_port         = 5000
      to_port           = 5000
      protocol          = "tcp"
      security_group_id = module.sg_alb_oregon.security_id
    }
  	]
}

module "sg_lambda" {
	source = "../../modules/networking/security"
	providers = {
		aws = aws.virginia
	}
	
	sg_name 		= var.sg_lambda
	sg_description  = var.sg_lambda_description
	vpc_id			= data.terraform_remote_state.vpc.outputs.virginia_vpc_id
	ingress 		= local.lambda_ingress
	egress  		= local.default_egress

}
 
module "sg_rds" {
	source = "../../modules/networking/security"
	providers = {
		aws = aws.virginia
	}
	
	sg_name 		= var.sg_rds_name
	sg_description  = var.sg_rds_description
	vpc_id			= data.terraform_remote_state.vpc.outputs.virginia_vpc_id
	ingress 		= local.rds_ingress
	egress  		= local.default_egress
	
	depends_on = [module.sg_lambda]
}

module "sg_alb_virginia" {
	source = "../../modules/networking/security"
	providers = {
		aws = aws.virginia
	}
	
	sg_name 		= var.sg_alb_virginia_name
	sg_description  = var.sg_alb_virginia_description
	vpc_id			= data.terraform_remote_state.vpc.outputs.virginia_vpc_id
	ingress 		= local.alb_virginia_ingress
	egress  		= local.default_egress
}

module "sg_ec2_virginia" {
	source = "../../modules/networking/security"
	providers = {
		aws = aws.virginia
	}
	
	sg_name 		= var.sg_ec2_virginia_name
	sg_description  = var.sg_ec2_virginia_description
	vpc_id			= data.terraform_remote_state.vpc.outputs.virginia_vpc_id
	ingress 		= local.ec2_virginia_ingress
	egress  		= local.default_egress
	
	depends_on = [module.sg_alb_virginia]
}

module "sg_alb_oregon" {
	source = "../../modules/networking/security"
	providers = {
		aws = aws.oregon
	}
	
	sg_name 		= var.sg_alb_oregon_name
	sg_description  = var.sg_alb_oregon_description
	vpc_id			= data.terraform_remote_state.vpc.outputs.oregon_vpc_id
	ingress 		= local.alb_oregon_ingress
	egress  		= local.default_egress
}

module "sg_ec2_oregon" {
	source = "../../modules/networking/security"
	providers = {
		aws = aws.oregon
	}
	
	sg_name 		= var.sg_ec2_oregon_name
	sg_description  = var.sg_ec2_oregon_description
	vpc_id			= data.terraform_remote_state.vpc.outputs.oregon_vpc_id
	ingress 		= local.ec2_oregon_ingress
	egress  		= local.default_egress
	
	depends_on = [module.sg_alb_oregon]
}
