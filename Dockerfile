# Pull the image from docker hub
FROM ubuntu:24.04

# Run the command for apt update
RUN apt-get update

# Run the command for apt install
RUN apt-get install -y golang

# Set the working directory
WORKDIR /app

# Copy the current directory contents into the container at /app
COPY ./server.go ./server.go
