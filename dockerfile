# Use the official Nextcloud image from Docker Hub
FROM nextcloud:latest

# Set environment variables for Nextcloud configuration
ENV MYSQL_PASSWORD=mysecretpassword
ENV MYSQL_DATABASE=nextcloud
ENV MYSQL_USER=nextcloud
ENV MYSQL_HOST=db

# Set the working directory to /var/www/html (default for Nextcloud)
WORKDIR /var/www/html

# Expose the necessary ports
EXPOSE 80

# Run Nextcloud's configuration scripts
CMD ["apache2-foreground"]
