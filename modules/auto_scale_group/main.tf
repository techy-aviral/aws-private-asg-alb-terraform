# Auto Scale Group
resource "aws_autoscaling_group" "web_asg" {
  desired_capacity   = 1
  max_size           = 1
  min_size           = 1

  launch_template {
    id      = aws_launch_template.webserver_launch_template.id
    version = "$Latest"
  }
  vpc_zone_identifier       = [var.subnet_id]
  
}

# Attachement ASG to Target Group
resource "aws_autoscaling_traffic_source_attachment" "auto_scale_group_attachment" {
  autoscaling_group_name = aws_autoscaling_group.web_asg.id
  
  traffic_source {
    identifier = var.aws_lb_target_group
    type       = "elbv2"
  }
}