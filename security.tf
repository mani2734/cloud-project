# Security Group fuer den oeffentlichen Application Load Balancer
resource "aws_security_group" "alb" {
  name        = "alpinepulse-alb-sg"
  description = "Allow public HTTP traffic to the Application Load Balancer"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "alpinepulse-alb-sg"
  }
}

# Eingehender HTTP-Traffic aus dem Internet zum Load Balancer
resource "aws_vpc_security_group_ingress_rule" "alb_http_internet" {
  security_group_id = aws_security_group.alb.id
  description       = "Allow HTTP from the internet"
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  to_port           = 80
  ip_protocol       = "tcp"
}

# Ausgehender HTTP-Traffic vom Load Balancer zu den Webservern
resource "aws_vpc_security_group_egress_rule" "alb_http_to_web" {
  security_group_id            = aws_security_group.alb.id
  description                  = "Allow HTTP from ALB to web instances"
  referenced_security_group_id = aws_security_group.web.id
  from_port                    = 80
  to_port                      = 80
  ip_protocol                  = "tcp"
}

# Security Group fuer die EC2-Webserver
resource "aws_security_group" "web" {
  name        = "alpinepulse-web-sg"
  description = "Allow HTTP traffic only from the Application Load Balancer"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "alpinepulse-web-sg"
  }
}

# Eingehender HTTP-Traffic zu EC2 ausschliesslich vom Load Balancer
resource "aws_vpc_security_group_ingress_rule" "web_http_from_alb" {
  security_group_id            = aws_security_group.web.id
  description                  = "Allow HTTP only from ALB"
  referenced_security_group_id = aws_security_group.alb.id
  from_port                    = 80
  to_port                      = 80
  ip_protocol                  = "tcp"
}

# Ausgehender Traffic der EC2-Instanzen, z. B. fuer Paketinstallation beim Start
resource "aws_vpc_security_group_egress_rule" "web_all_outbound" {
  security_group_id = aws_security_group.web.id
  description       = "Allow outbound traffic for instance setup"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}