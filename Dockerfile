# Use official Nginx image
FROM nginx:alpine

# Set working directory
WORKDIR /usr/share/nginx/html

# Remove default nginx index
RUN rm -rf ./*

# Copy your HTML file(s) into container
COPY index.html .

# Expose port 8001
EXPOSE 8001

# Run Nginx on port 8001
CMD ["nginx", "-g", "daemon off;", "-c", "/etc/nginx/nginx.conf"]
