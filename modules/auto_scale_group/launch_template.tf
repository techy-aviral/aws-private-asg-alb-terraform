# Launch Template for Auto Scaling Group
resource "aws_launch_template" "webserver_launch_template" {
  name = "webserver-launch-template"

  block_device_mappings {
    device_name = "/dev/xvda"
    ebs {
      volume_size = 8
    }
  }
  instance_type = var.instance_type
  image_id = var.ami
  vpc_security_group_ids= var.vpc_security_group_ids
  
}