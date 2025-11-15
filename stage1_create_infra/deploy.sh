#!/bin/bash

echo "===== Stage 1: Create_Infra ====="
terraform init
terraform apply -auto-approve

echo "===== Saving Terraform Outputs ====="
terraform output > terraform_output.txt

echo "===== Stage 2: Deploy_Apps ====="
terraform apply -auto-approve  # triggers remote provisioners again

echo "===== Stage 3: Test_Solution ====="
FRONTEND_DNS=$(terraform output -raw frontend_dns)
echo "Frontend available at: http://$FRONTEND_DNS"
curl http://$FRONTEND_DNS
