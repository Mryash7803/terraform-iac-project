# Create Security Group
resource "aws_security_group" "web_sg" {
  name        = "web_sg"
  description = "Allow SSH and HTTP"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "web" {
  ami                    = "ami-0d79a5965912eecc9" # Update this for your region
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.web_sg.id]

  tags = {
    Name = "Terraform-EC2"
  }
}

resource "aws_s3_bucket" "bucket" {
  bucket = var.bucket_name
  force_destroy = true

  tags = {
    Name = "TerraformS3"
  }
}
data "aws_vpc" "default" {
  default = true
}
resource "aws_s3_object" "uploaded_file" {
  bucket = aws_s3_bucket.bucket.bucket     # Referencing the S3 bucket you created
  key    = "uploads/semple.txt"            # S3 object key (folder/object name)
  source = "${path.module}/semple.txt"     # Local file path
  etag   = filemd5("${path.module}/semple.txt")  # To detect file changes
}
