# Terraform AWS Project — End-to-End Infrastructure Setup


## Areas Covered

The following areas are covered step-by-step within this project:

1. AWS IAM Setup — Create and configure an IAM user for Terraform access.
2. Local Environment Setup — Install Terraform, AWS CLI, and configure credentials.
   -- vscode
   -- Add AWS toolkit extension
   -- dd terraform extension
3. AWS Provider and Terraform Init — Define the provider and initialize the project.
4. VPC and Terraform Apply — Create a Virtual Private Cloud and deploy infrastructure.
5. Terraform State — Understand how Terraform stores and manages state files.
6. Terraform Destroy — Safely remove all deployed resources.
7. Subnet and Referencing — Create subnets and reference resources dynamically.
8. Internet Gateway (IGW) and terraform fmt — Create an IGW and format code consistently.
9. Route Table — Define and manage routing tables for network traffic.
10. Route Table Association — Associate routes with subnets.
11. Security Group — Control inbound/outbound traffic for EC2 instances.
12. AMI Datasource — Dynamically fetch Amazon Machine Image (AMI) IDs.
13. Key Pair — Generate or import SSH key pairs for EC2 access.
14. EC2 Instance — Launch virtual machines inside the VPC.
15. Userdata and the file() Function — Use templates to bootstrap instances.
16. SSH Config Scripts — Automate SSH configuration for easier access.
17. Provisioner and templatefile() — Automate post-deployment configuration.
18. Deployment and Replace — Redeploy or replace resources when configurations change.
19. Variables — Define reusable parameters for flexibility.
20. Variable Precedence — Understand how Terraform loads variable values.
21. Conditional Expressions — Apply logic to resource creation.
22. Outputs — Display useful values after apply (e.g., IP, instance ID).


##  Project Structure

| File | Description |
|------|--------------|
| main.tf | Main infrastructure configuration (VPC, subnets, EC2, etc.) |
| providers.tf | AWS provider configuration and region settings |
| datasources.tf | AMI and other dynamic data lookups |
| variables.tf | Variables and defaults used across the project |
| terraform.tfvars | Environment-specific variable values |
| outputs.tf | Useful outputs (public IPs, SSH command, etc.) |
| userdata.tpl | Script executed on EC2 boot |
| linux-ssh-config.tpl / windows-ssh-config.tpl | SSH config templates |



##  How to Run

1. Initialize Terraform

   terraform init


2. Validate configuration

   terraform validate


3. Format files

   terraform fmt

4. Plan

   terraform plan 


5. Apply

   terraform apply 
  

6. View Outputs

   terraform output

7. Destroy (when done)

   terraform destroy -auto-approve



##  Learning Outcomes

By completing this project, you will:

 Understand how to structure a Terraform project  
 Learn to provision AWS resources safely  
 Master core Terraform commands and workflows  
 Gain experience with reusable configurations and templates  
 Learn the principles of declarative infrastructure management



##  Next Steps

- Move Terraform state to S3 backend with DynamoDB locking.  
- Modularize your configuration (VPC, network, EC2).  
- Add GitHub Actions to automatically run `terraform fmt` and `terraform validate`.  
- Integrate monitoring (CloudWatch or Prometheus) into your EC2 instances.


Author: Nicholas Mariga Gichuba  
Project: Terraform AWS Infrastructure Lab  
Purpose: Learning and automating AWS resource management using Terraform.
