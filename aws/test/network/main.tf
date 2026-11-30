data "aws_vpc" "default" {
  default = true
}

resource "aws_security_group" "t3_micro_instance_sg" {
  name        = "t3-micro-instance-sg"
  description = "Security group for t3-micro-instance: no inbound, all outbound"
  vpc_id      = data.aws_vpc.default.id

  tags = {
    Name = "t3-micro-instance-sg"
  }
}

resource "aws_vpc_security_group_egress_rule" "t3_micro_instance_sg_egress_all" {
  security_group_id = aws_security_group.t3_micro_instance_sg.id
  description       = "Allow all outbound traffic"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"

  tags = {
    Name = "t3-micro-instance-sg-egress-all"
  }
}

output "security_group_id" {
  description = "ID of the t3-micro-instance security group"
  value       = aws_security_group.t3_micro_instance_sg.id
}

output "security_group_egress_rule_id" {
  description = "ID of the allow-all egress rule"
  value       = aws_vpc_security_group_egress_rule.t3_micro_instance_sg_egress_all.id
}