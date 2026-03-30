data "aws_s3_bucket" "artifacts" {
  bucket = "chinmayto-nexus-artifacts-bucket"
}

data "aws_caller_identity" "current" {}
