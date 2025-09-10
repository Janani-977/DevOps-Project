#!/bin/bash
set -e

# Mandatory parameters
if [ -z "$USERNAME" ] || [ -z "$PASSWORD" ] || [ -z "$ENV" ] || [ -z "$TAG" ]; then
  echo "Usage: USERNAME=<dockerhub-user> PASSWORD=<dockerhub-pass> ENV=<env> TAG=<tag> ./deploy.sh"
  exit 1
fi

# Docker Hub Login
echo "$PASSWORD" | docker login -u "$USERNAME" --password-stdin

USERNAME=$USERNAME ENV=$ENV TAG=$TAG docker-compose -f docker-compose.deploy.yml up -d

echo "Deployment completed: $USERNAME/$ENV-react-app:$TAG is running"fi

USERNAME=$USERNAME ENV=$ENV TAG=$TAG docker-compose -f docker-compose.deploy.yml up -d

echo "Deployment completed: $USERNAME/react-app:$ENV-$TAG is running"
