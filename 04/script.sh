#!/bin/bash

service nginx start
gcc *.c -lfcgi
nginx -s reload
./a.out