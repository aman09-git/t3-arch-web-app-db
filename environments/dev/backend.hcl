bucket         = "amzn-t3-arch"
key            = "three-tier/dev/terraform.tfstate"
region         = "us-east-1"
dynamodb_table = "terraform-state-locks"
encrypt        = true
key_name = "t3-arch-dev-key.pem"