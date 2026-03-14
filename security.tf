resource "aws_security_group" "oracle_rds_sg" {
    vpc_id = aws_vpc.oracle_main_vpc.id
    name = "oracle_rds_sg"
    description = "Allowing the access to oracle rds port 1521"
  tags = {
    name="oracle_rds"
  }
}

resource "aws_vpc_security_group_ingress_rule" "oracle_rds_inbound" {
    to_port = 1521
    from_port = 1521
    security_group_id = aws_security_group.oracle_rds_sg.id
    ip_protocol = "tcp"
    cidr_ipv4 = "103.120.51.21/32"
    

tags = {
  name="oracle_rds"
}
  
}

resource "aws_vpc_security_group_egress_rule" "oracle_rds_outbound" {

    security_group_id = aws_security_group.oracle_rds_sg.id
    ip_protocol = -1
    cidr_ipv4 = "0.0.0.0/0"
    tags = {
      name="oracle_rds"
    }

  
}