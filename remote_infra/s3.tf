resource "aws_s3_bucket" "remote_s3" {
  bucket = "bijaya-state-bucket"

  tags = {
    Name        = "bijaya-state-bucket"
    #Environment = "Dev"
  }
}