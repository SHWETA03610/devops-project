#!/bin/bash
sudo apt update -y
sudo apt install docker.io -y
sudo systemctl start docker
sudo systemctl enable docker
sudo usermod -aG docker ubuntu

# Pull and run frontend Docker container
docker pull shweta610/frontend:latest
docker run -d -p 80:80 --name frontend shweta610/frontend:latest
