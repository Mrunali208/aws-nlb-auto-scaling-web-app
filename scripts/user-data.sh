#!/bin/bash

# Update packages
yum update -y

# Install Apache
yum install -y httpd

# Start Apache
systemctl start httpd
systemctl enable httpd

# Create HTML page
cat <<EOF > /var/www/html/index.html
<!DOCTYPE html>
<html>
<head>
    <title>NLB App</title>
</head>
<body style="text-align:center; margin-top:50px;">
    <h1>🚀 AWS NLB Auto Scaling App</h1>
    <p>Instance ID: $(curl -s http://169.254.169.254/latest/meta-data/instance-id)</p>
</body>
</html>
EOF