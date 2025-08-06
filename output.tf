output "instance_id" {
  value = aws_instance.web.id
}

output "s3_bucket" {
  value = aws_s3_bucket.bucket.bucket
}
