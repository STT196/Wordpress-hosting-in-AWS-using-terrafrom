#bin/bash
sudo dnf install wget php-mysqlnd httpd php-fpm php-mysqli php-json php-devel -y
wget https://wordpress.org/latest.tar.gz
tar -xzf latest.tar.gz
sudo mv wordpress/* /var/www/html/
sudo chown -R apache:apache /var/www/html/
sudo chmod -R 755 /var/www/html/

