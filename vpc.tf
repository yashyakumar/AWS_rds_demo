resource "aws_vpc" "oracle_main_vpc" {
    cidr_block = "10.0.0.0/16"
    instance_tenancy = "default"
    enable_dns_support   = true
    enable_dns_hostnames = true
    tags = {
      name="oracle_rds"
    }
    }
  
resource "aws_subnet" "rds_subnet_1a" {
    vpc_id = aws_vpc.oracle_main_vpc.id
    cidr_block = "10.0.1.0/24"
    availability_zone = "ap-south-1a"

    tags = {
      name="oracle_rds"
    }
  
}

resource "aws_subnet" "rds_subnet_1b" {
    vpc_id = aws_vpc.oracle_main_vpc.id
    cidr_block = "10.0.16.0/24"
    availability_zone = "ap-south-1b"

    tags = {
      name="oracle_rds"
    }
  
}

resource "aws_db_subnet_group" "rds_subnet_grp" {
    name = "rds_subnet_grp"
    subnet_ids = [aws_subnet.rds_subnet_1a.id,aws_subnet.rds_subnet_1b.id]

    tags = {
      name="oracle_rds"
    }

  
}
resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.oracle_main_vpc.id

  tags = {
    Name = "oracle_rds"
  }
}