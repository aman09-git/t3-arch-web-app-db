terraform {
  backend "s3" {}
  # {
  #   bucket         = "amzn-t3-arch"
  #   key            = "three-tier/dev/terraform.tfstate"
  #   region         = "us-east-1"
  #   dynamodb_table = "terraform-locks"
  #   encrypt        = true
  # }
}
