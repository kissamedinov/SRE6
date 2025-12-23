provider "aws" {
  region = "eu-north-1"
}

resource "aws_instance" "web_server" {
  ami           = "ami-0914547665e6a707c"  # Ubuntu 20.04 for eu-north-1
  instance_type = "t3.micro"
  key_name      = "sultankey"  # Replace with your key pair name

  vpc_security_group_ids = ["sg-0d896893f48c50e5e"]  # Use this, NOT `security_groups`

  user_data = <<-EOF
              #!/bin/bash
              sudo apt-get update
              sudo apt-get install -y docker.io
              sudo systemctl start docker
              sudo docker run -d -p 80:80 nginx
              EOF

  tags = {
    Name = "WebServer"
  }
}

output "public_ip" {
  value = aws_instance.web_server.public_ip
}

