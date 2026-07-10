#!/bin/bash

read -p "Enter image name: " imageName

if [ -f Dockerfile ]; then
    if docker build -t "$imageName" .; then
        echo "Image built successfully."
    else
        echo "Image build failed."
        exit 1
    fi
else
    echo "Dockerfile not found."
    exit 1
fi

read -p "Enter external port: " extPort
read -p "Enter internal port: " intPort

if docker image inspect "$imageName" >/dev/null 2>&1; then
    docker run -d -p "$extPort":"$intPort" --name "${imageName}-container" "$imageName"
else
    echo "Image not found."
    exit 1
fi

docker ps -a

read -p "Enter container ID or name to view logs: " containerId

docker logs "$containerId"
