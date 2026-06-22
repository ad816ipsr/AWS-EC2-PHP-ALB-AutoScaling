#!/bin/bash

# Update Ubuntu
apt update -y

# Install Apache and PHP
apt install apache2 php libapache2-mod-php -y

# Start Apache
systemctl start apache2
systemctl enable apache2

# Remove default page
rm -f /var/www/html/index.html

# Create PHP application
cat <<EOF > /var/www/html/index.php
<?php
echo "<h1>Hello from Auto Scaling PHP Application</h1>";
echo "<h2>Server IP: " . \$_SERVER['SERVER_ADDR'] . "</h2>";
echo "<h2>Hostname: " . gethostname() . "</h2>";
?>
EOF

# Restart Apache
systemctl restart apache2
