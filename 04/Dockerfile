FROM nginx:latest
# USER root
RUN apt-get update && apt-get install -y \
    gcc \
    nginx \
    libfcgi-dev \
    spawn-fcgi && \
    rm -rf /var/lib/apt/lists
COPY ./nginx/nginx.conf /etc/nginx/
COPY ./server.c /home/
COPY ./script.sh /home/
WORKDIR /home/
RUN chmod +x script.sh
CMD ["sh", "./script.sh"]