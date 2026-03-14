Oracle RDS Deployment using Terraform

Overview

This projects provisions an oracle RDS in AWS using Terraform

Architecture:
VPC-> with 2 subnets in different AZ
Security Groups ->allwoing access to only 1521
Oracle Software -> Standard Edition2 with 19c version

prerequisites:
Terraform
aws cli configured
S3 bucket

Terraform files:
    vpc.tf --> For configuring vpc,igw,subnets,subnetgroup
    security.tf --> For configuring security group rules
    variables.tf --> used for passing password
    providers.tf --> aws provider and default region
    rds.tf --> Main config file which will procure oracle rds
    outputs.tf --> to output the rds endpoint and port

How to Run:
terraform init
Terraform validate
Terraform plan
Terraform apply 
Terraform destroy


Screenshot of the Deployment:

![alt text](<Screenshot from 2026-03-14 15-45-37.png>)

Production Considerations:

Need to use multi-AZ for HA
Need to take automated backups
Need to restrict in private subnet
Parameter group customization
Need to use enterprise edition
