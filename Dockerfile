# FROM nginx
# RUN rm -rf /usr/share/nginx/html/index.html
# RUN rm -rf /etc/nginx/nginx.conf
# RUN rm -rf /etc/nginx/conf.d/default.conf
# COPY roboshop.conf /etc/nginx/nginx.conf
# ADD static /usr/share/nginx/html/

#=======================================================================================================================
# Use a lightweight Alpine-based Nginx image.
# Smaller image size means faster downloads and fewer vulnerabilities.
FROM nginx:mainline-alpine3.21-slim


# Remove the default Nginx home page.
# Remove the default nginx.conf file.
# Remove the default configuration directory so that only our
# own configuration is used.
RUN rm -rf /usr/share/nginx/html/index.html && \
    rm -rf /etc/nginx/nginx.conf && \
    rm -rf /etc/nginx/conf.d/default.conf

# Create temporary directories used internally by Nginx.
# These directories are used for caching and request processing.
RUN mkdir -p /var/cache/nginx/client_temp && \
    mkdir -p /var/cache/nginx/proxy_temp && \
    mkdir -p /var/cache/nginx/fastcgi_temp && \
    mkdir -p /var/cache/nginx/uwsgi_temp && \
    mkdir -p /var/cache/nginx/scgi_temp


# Give ownership of the directories to the nginx user.
# This allows Nginx to read and write files without running
# the container as the root user.
RUN chown -R nginx:nginx /var/cache/nginx && \
    chown -R nginx:nginx /etc/nginx && \
    chmod -R 755 /etc/nginx && \
    chown -R nginx:nginx /var/log/nginx


# Create the Nginx process ID (PID) file.
# Nginx uses this file to store its process information.
RUN touch /var/run/nginx.pid && \
    chown -R nginx:nginx /var/run/nginx.pid /run/nginx.pid


# Copy our custom Nginx configuration file into the container.
COPY roboshop.conf /etc/nginx/nginx.conf


# Copy all static frontend files into the default Nginx location.
COPY static /usr/share/nginx/html/


# Run the container as the nginx user instead of the root user.
# This is considered a security best practice.
USER nginx