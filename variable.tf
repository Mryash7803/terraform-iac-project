variable "instance_type" {
  default = "t2.micro"
}

variable "bucket_name" {
  default = "my-iac-s3-bucket-123456" # MUST BE globally unique
}
