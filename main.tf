locals {
  env_config = {
    dev = {
      instance_type = "t2.micro"
      min_size      = 1
    }
    staging = {
      instance_type = "t3.small"
      min_size      = 2
    }
    prod = {
      instance_type = "t3.medium"
      min_size      = 4
    }
  }
 
  cfg = local.env_config[terraform.workspace]
}
 
resource "aws_instance" "app" {
  ami           = var.ami_id
  instance_type = local.cfg.instance_type
 
  tags = {
    Environment = terraform.workspace
  }
}
# Test GitHub Actions
