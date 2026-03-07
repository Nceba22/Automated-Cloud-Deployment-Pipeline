
provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "app_server" {
  ami           = "ami-0c02fb55956c7d316"
  instance_type = "t2.micro"

  user_data = <<-EOF
              #!/bin/bash
              apt update -y
              apt install docker.io -y
              systemctl start docker
              docker run -d -p 80:5000 YOUR_DOCKERHUB_USERNAME/cloud-pipeline-app:latest
              EOF

  tags = {
    Name = "DevOpsPipelineServer"
  }
}