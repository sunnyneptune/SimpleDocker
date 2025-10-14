#!/bin/bash

gcc *.c -lfcgi -o nginx_server
service nginx start
nginx -s reopen
./nginx_server