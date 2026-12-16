resource "aws_s3_bucket" "my_bucket" {
  bucket        = "${var.env}-${var.bucket_name}"
  force_destroy = var.env != "prod" #prod bucket must be emptied before destroy

  tags = {
    Name        = "${var.env}-${var.bucket_name}"
    Environment = var.env
  }
}
