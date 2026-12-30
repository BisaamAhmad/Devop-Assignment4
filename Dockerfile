
# --------------------------------------------------
# DOCKER PRACTICE ASSIGNMENT NO. 4
# NGINX WEB SERVER USING UBUNTU
# --------------------------------------------------

# Step 1: Use Ubuntu latest as the base image
FROM ubuntu:latest

# Step 2: Prevent interactive package installation
ENV DEBIAN_FRONTEND=noninteractive

# Step 3: Update packages and install NGINX
RUN apt-get update && \
    apt-get install -y --no-install-recommends nginx ca-certificates && \
    rm -rf /var/lib/apt/lists/*

# Step 4: Copy website HTML file
COPY index.html /var/www/html/index.html

# Step 5: Copy custom NGINX configuration
COPY mysite.conf /etc/nginx/sites-available/mysite.conf

# Step 6: Enable custom NGINX configuration
RUN rm -f /etc/nginx/sites-enabled/default && \
    ln -s /etc/nginx/sites-available/mysite.conf \
    /etc/nginx/sites-enabled/mysite.conf

# Step 7: Validate NGINX configuration during image build
RUN nginx -t

# Step 8: Expose HTTP port
EXPOSE 80

# Step 9: Start NGINX as the container's main process
ENTRYPOINT ["nginx", "-g", "daemon off;"]
