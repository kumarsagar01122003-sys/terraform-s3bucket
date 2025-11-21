resource "aws_s3_bucket" "my_bucket" {
  bucket = "my-bucket-011220038989"

  tags = {
    Name        = "My bucket"
    Environment = "Dev"
  }
}

resource "aws_s3_object" "my_object" {
  bucket = aws_s3_bucket.my_bucket.bucket
  key    = "test.txt"
  source = "${path.module}/test.txt"

  # The filemd5() function is available in Terraform 0.11.12 and later
  # For Terraform 0.11.11 and earlier, use the md5() function and the file() function:
  # etag = "${md5(file("path/to/file"))}"
  etag       = filemd5("${path.module}/test.txt")
  depends_on = [aws_s3_bucket.my_bucket]
}
