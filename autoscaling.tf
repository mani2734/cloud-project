# Auto Scaling Group fuer hochverfuegbare EC2-Webserver
resource "aws_autoscaling_group" "web" {
  name                      = "alpinepulse-web-asg"
  min_size                  = 2
  desired_capacity          = 2
  max_size                  = 6
  health_check_type         = "ELB"
  health_check_grace_period = 300

  vpc_zone_identifier = [
    aws_subnet.public_a.id,
    aws_subnet.public_b.id
  ]

  target_group_arns = [
    aws_lb_target_group.web.arn
  ]

  launch_template {
    id      = aws_launch_template.web.id
    version = "$Latest"
  }

  tag {
    key                 = "Name"
    value               = "alpinepulse-web-asg-instance"
    propagate_at_launch = true
  }

  lifecycle {
    ignore_changes = [desired_capacity]
  }
}

# Zielwertbasierte Skalierung anhand der durchschnittlichen CPU-Auslastung
resource "aws_autoscaling_policy" "web_cpu_target" {
  name                   = "alpinepulse-web-cpu-target"
  autoscaling_group_name = aws_autoscaling_group.web.name
  policy_type            = "TargetTrackingScaling"

  target_tracking_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ASGAverageCPUUtilization"
    }

    target_value = 60.0
  }
}