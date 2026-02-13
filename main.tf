resource "aws_instance" "my_ec2" {
  ami           = "ami-0f5ee92e2d63afc18"   # Amazon Linux 2 (Mumbai)
  instance_type = "t3.micro"

  user_data = <<-EOF
              #!/bin/bash
              sudo yum update -y

              # Install Git
              sudo yum install git -y

              # Install Java (Jenkins requirement)
              sudo amazon-linux-extras install java-openjdk11 -y

              # Install Jenkins
              sudo wget -O /etc/yum.repos.d/jenkins.repo https://pkg.jenkins.io/redhat-stable/jenkins.repo
              sudo rpm --import https://pkg.jenkins.io/redhat-stable/jenkins.io.key
              sudo yum install jenkins -y
              sudo systemctl start jenkins
              sudo systemctl enable jenkins

              # Install Docker
              sudo yum install docker -y
              sudo systemctl start docker
              sudo systemctl enable docker
              sudo usermod -aG docker ec2-user
              sudo usermod -aG docker jenkins

              EOF

  tags = {
    Name = "Terraform-EC2-AutoSetup"
  }
}