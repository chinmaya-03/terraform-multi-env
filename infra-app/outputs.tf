output "ec2_public_ip" {
  value = aws_instance.my_instance[*].public_ip
}

output "ec2_public_dns" {
  value = aws_instance.my_instance[*].public_dns
}

output "bucket_name" {
  value = aws_s3_bucket.my_bucket.bucket
}

output "table_name" {
  value = aws_dynamodb_table.basic-dynamodb-table.name
}
