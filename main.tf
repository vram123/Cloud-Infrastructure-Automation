locals {
  common_tags = merge({
    Project = var.project_name
  }, var.tags)
}

resource "aws_instance" "monitor" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.public.id
  vpc_security_group_ids      = [aws_security_group.instance_sg.id]
  key_name                    = var.key_name
  iam_instance_profile        = aws_iam_instance_profile.ec2_profile.name
  associate_public_ip_address = true

  user_data = templatefile("${path.module}/cloud-init.yaml.tftpl", {
    agent_py = file("${path.module}/../monitoring/agent.py")
  })

  tags = merge(local.common_tags, {
    Name = "${var.project_name}-ec2"
    Role = "monitor"
  })
}
