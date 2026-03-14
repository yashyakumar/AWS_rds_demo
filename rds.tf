resource "aws_db_instance" "oracle_rds" {
    
  instance_class = "db.t3.medium"
  engine = "oracle-se2"
  engine_version = "19.0.0.0.ru-2025-10.rur-2025-10.r1"
  allocated_storage = 30
  max_allocated_storage =50
  identifier = "oracle_rds_demo"


  db_subnet_group_name = aws_db_subnet_group.rds_subnet_grp.id
  db_name = "MyOraDB"
  username = "dbadmin"
  password = var.rds_password
  multi_az = false
  skip_final_snapshot = true
  publicly_accessible = true
  license_model = "license-included"
  vpc_security_group_ids = [aws_security_group.oracle_rds_sg.id]
  tags = {
    name="oracle_rds"
  }
  
}