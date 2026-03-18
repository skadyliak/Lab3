#!/bin/bash

apt-get update -y
apt-get install -y apache2

mkdir -p ${doc_root}

cat <<EOF > ${doc_root}/index.html
<!DOCTYPE html>
<html>
<head><title>Lab 3_09</title></head>
<body>
    <h1>${server_name}</h1>
</body>
</html>
EOF

chown -R www-data:www-data ${doc_root}
chmod -R 755 ${doc_root}

sed -i 's/Listen 80/Listen ${web_port}/' /etc/apache2/ports.conf

echo "<Directory ${doc_root}>" >> /etc/apache2/apache2.conf
echo "    Options Indexes FollowSymLinks" >> /etc/apache2/apache2.conf
echo "    AllowOverride None" >> /etc/apache2/apache2.conf
echo "    Require all granted" >> /etc/apache2/apache2.conf
echo "</Directory>" >> /etc/apache2/apache2.conf

cat <<EOF > /etc/apache2/sites-available/custom.conf
<VirtualHost *:${web_port}>
    ServerName ${server_name}
    DocumentRoot ${doc_root}
    ErrorLog \$${APACHE_LOG_DIR}/error.log
    CustomLog \$${APACHE_LOG_DIR}/access.log combined
</VirtualHost>
EOF

a2dissite 000-default.conf
a2ensite custom.conf

systemctl restart apache2