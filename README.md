
# Assignment No. 4 - Docker Practice

## Project Title
NGINX Web Server Using Ubuntu Docker Image

## Project Description

This project demonstrates Docker containerization by
creating an NGINX web server using the Ubuntu latest
base image.

The Dockerfile installs NGINX, copies an HTML website
and a custom NGINX configuration file into the image,
and starts the NGINX service automatically using
Docker ENTRYPOINT.

## Technologies Used

- Docker
- Ubuntu Latest
- NGINX
- HTML5
- Dockerfile
- Git
- GitHub
- Visual Studio Code

## Project Files

### index.html
Contains the website homepage served by NGINX.

### mysite.conf
Contains the custom NGINX server configuration.

### Dockerfile
Defines the Docker image build instructions.

## Docker Image

Image Name:
my-nginx-website

Image Tag:
latest

Base Image:
ubuntu:latest

## Docker Configuration

- NGINX HTTP Port: 80
- Host Port: 8080
- Container Port: 80
- Website Root: /var/www/html
- Default Page: index.html

## Docker Commands

Check Docker version:

docker --version

Build image:

docker build -t my-nginx-website:latest .

View images:

docker images

Run container:

docker run -d -p 8080:80 --name my-nginx-container my-nginx-website:latest

View running containers:

docker ps

Test NGINX configuration:

docker exec my-nginx-container nginx -t

Check website:

http://localhost:8080

View logs:

docker logs my-nginx-container

Stop container:

docker stop my-nginx-container

Start container:

docker start my-nginx-container

## Docker ENTRYPOINT

The following command is used as the Docker
container entrypoint:

ENTRYPOINT ["nginx", "-g", "daemon off;"]

It starts NGINX in the foreground and keeps
the Docker container running.

## Expected Result

The Docker image is successfully built using Ubuntu
latest, and the NGINX web server runs inside the
Docker container.

The website is accessible at:

http://localhost:8080

## Assignment Information

Assignment No: 4
Assignment Title: Docker Practice
Student Name: Bisaam Ahmad
