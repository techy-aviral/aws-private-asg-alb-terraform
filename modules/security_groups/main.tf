# Security Group for EC2 instance
resource "aws_security_group" "my_sg" {
  name        = "my-sg"
  description = "Allow HTTP traffic"
  vpc_id = var.vpc_id
  tags = {
    Name = "my-sg"
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    security_groups = [aws_security_group.lb_security_group.id]
  }
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }
}

# Security Group for Application Load Balancer
resource "aws_security_group" "lb_security_group"{
  name="lb-security-group"
  description = "Allow HTTP"
  vpc_id = var.vpc_id
  tags = {
    Name = "load-balancer-security-group"
  }
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]

  }
  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }
}

# Output  for consumption for other modules
output "security_group_id" {
  value = aws_security_group.my_sg.id
}

output "lb_security_group_id" {
  value = aws_security_group.lb_security_group.id
  
}