# Oeffentlicher Application Load Balancer fuer eingehende Webanfragen
resource "aws_lb" "web" {
  name               = "alpinepulse-web-alb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.alb.id]

  subnets = [
    aws_subnet.public_a.id,
    aws_subnet.public_b.id
  ]

  tags = {
    Name = "alpinepulse-web-alb"
  }
}

# Zielgruppe fuer die EC2-Webserver
resource "aws_lb_target_group" "web" {
  name     = "alpinepulse-web-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = aws_vpc.main.id

  health_check {
    enabled             = true
    healthy_threshold   = 2
    unhealthy_threshold = 2
    interval            = 30
    timeout             = 5
    path                = "/"
    protocol            = "HTTP"
    matcher             = "200"
  }

  tags = {
    Name = "alpinepulse-web-target-group"
  }
}

# HTTP-Listener: Anfragen an die Target Group weiterleiten
resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.web.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.web.arn
  }

  tags = {
    Name = "alpinepulse-http-listener"
  }
}