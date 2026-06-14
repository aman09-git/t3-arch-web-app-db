bucket         = "amzn-t3-arch"
key            = "three-tier/prod/terraform.tfstate"
region         = "us-east-1"
dynamodb_table = "terraform-state-locks"
encrypt        = true