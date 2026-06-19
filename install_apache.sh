#!/bin/bash

yum upgrade -y
yum install httpd -y
systemctl start httpd
systemctl enable httpd
echo "userdata started" > /tmp/mohit.txt