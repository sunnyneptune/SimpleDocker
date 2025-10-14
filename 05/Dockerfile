FROM debian
USER root
WORKDIR /home/
RUN apt-get update && apt-get install -y \
    gcc \
    nginx \
    libfcgi-dev \
    spawn-fcgi && \
    rm -rf /var/lib/apt/lists
COPY ./nginx/nginx.conf /etc/nginx/
COPY ./server.c /home/
COPY ./script.sh /home/
RUN chmod u-s /usr/bin/su && \
    chmod u-s /usr/bin/chsh && \
    chmod u-s /usr/bin/mount && \
    chmod u-s /usr/bin/umount && \
    chmod g-s /usr/bin/wall && \
    chmod g-s /usr/bin/chage && \
    chmod g-s /usr/bin/expiry && \
    chmod g-s /usr/sbin/unix_chkpwd && \
    chmod u-s /usr/bin/passwd && \
    chmod u-s /usr/bin/newgrp && \
    chmod u-s /usr/bin/chfn && \
    chmod u-s /usr/bin/gpasswd && \
    useradd nginx && \
    chown -R nginx:nginx /home && \
    chmod -R 755 /home && \
    chown -R nginx:nginx /var/log/nginx && \
    chown -R nginx:nginx /etc/nginx/conf.d && \
    touch /run/nginx.pid && \
    chown -R nginx:nginx /run/nginx.pid
USER nginx
CMD [ "sh", "./script.sh"]
HEALTHCHECK --interval=1m --timeout=5s --retries=3 CMD curl -f http://localhost:80/ || exit 1