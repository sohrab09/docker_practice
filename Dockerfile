# Pull the image from docker hub
FROM ubuntu:24.04

# Run the command for apt update
RUN apt update

# Run the command for apt install
RUN apt install -y golang

# Set the working directory
# WORKDIR /app
RUN mkdir /app

# Copy the current directory contents into the container at /app
# COPY ./server.go ./server.go
COPY ./server.go ./server.go

# Run the command for go build
CMD ["go", "run", "server.go"]