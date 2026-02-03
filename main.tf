provider "aws" {
  region = "us-east-1"
}

# -------------------------
# S3 Bucket for ML Data
# -------------------------
resource "aws_s3_bucket" "ml_data" {
  bucket = "mlops-demo-bucket-03022026"

  tags = {
    Name = "mlops-ml-data"
    Env  = "dev"
  }
}

resource "aws_s3_bucket_versioning" "ml_data_versioning" {
  bucket = aws_s3_bucket.ml_data.id

  versioning_configuration {
    status = "Enabled"
  }
}
output "s3_bucket_name" {
  value = aws_s3_bucket.ml_data.bucket
}


# -------------------------
# Security Group
# -------------------------
resource "aws_security_group" "ml_sg" {
  name = "mlops-sg"

  ingress {
    description = "SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "mlops-sg"
  }
}

# -------------------------
# Latest Amazon Linux AMI
# -------------------------
data "aws_ami" "amazon_linux" {
  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

# -------------------------
# EC2 ML Server
# -------------------------
resource "aws_instance" "ml_server" {
  ami           = data.aws_ami.amazon_linux.id
  instance_type = "t3.micro"
  key_name = "masterkey"

  vpc_security_group_ids = [aws_security_group.ml_sg.id]
  iam_instance_profile = aws_iam_instance_profile.ec2_profile.name
  user_data = file("bootstrap.sh")
  tags = {
    Name = "mlops-server"
  }
}
output "instance_public_ip" {
  value = aws_instance.ml_server.public_ip
}

resource "aws_iam_role" "ec2_s3_role" {
  name = "mlops-ec2-s3-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
    }]
  })
}
resource "aws_iam_role_policy_attachment" "s3_attach" {
  role       = aws_iam_role.ec2_s3_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3FullAccess"
}
resource "aws_iam_instance_profile" "ec2_profile" {
  name = "mlops-ec2-profile"
  role = aws_iam_role.ec2_s3_role.name
}
