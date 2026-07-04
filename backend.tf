terraform {
  backend "s3" {
    bucket         = "tf-state-chaithanya-20260627"
    key            = "labs/uc02/terraform.tfstate"
    region         = "us-west-2"
    encrypt        = true
    dynamodb_table = "tf-state-lock"
  }
}
