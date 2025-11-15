#!/bin/bash

# Log everything to a file
exec > /home/ubuntu/backend.log 2>&1
exec 2>&1

echo "STARTING BACKEND.SH"

# Update and install Docker
sudo apt-get update
sudo apt-get install -y docker.io

# Start Docker
sudo systemctl start docker
sudo systemctl enable docker

# Remove old container if it exists
sudo docker rm -f mysql-backend || true

# Run MySQL container
sudo docker run -d \
  --name mysql-backend \
  -e MYSQL_ROOT_PASSWORD=rootpassword \
  -e MYSQL_DATABASE=sampledb \
  -p 3306:3306 \
  mysql:5.7

# Show running containers
sudo docker ps

echo "END OF SCRIPT"
