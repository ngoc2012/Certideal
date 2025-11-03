#!/bin/sh

# Ensure proper permissions
chown -R mysql:mysql /var/lib/mysql
chmod 750 /var/lib/mysql

mkdir -p /run/mysqld
chown -R mysql:mysql /run/mysqld

# Check if database already initialized
if [ ! -d "/var/lib/mysql/mysql" ]; then
  echo "MySQL not initialized, running mariadb-install-db..."
  mariadb-install-db --user=mysql --datadir=/var/lib/mysql

  # Start MariaDB daemon in background
  mariadbd-safe --user=mysql --datadir=/var/lib/mysql &

  # Wait for MariaDB to start
  until mariadb-admin ping --silent; do
    echo "Waiting for MySQL to start..."
    sleep 2
  done

  echo "Running mysql_secure_installation with Expect..."
  expect << EOF
spawn mariadb-secure-installation

expect "Enter current password for root (enter for none):"
send "\r"

expect "Switch to unix_socket authentication"
send "y\r"

expect "Change the root password?"
send "y\r"

expect "New password:"
send "$DB_ROOT_PASSWORD\r"

expect "Re-enter new password:"
send "$DB_ROOT_PASSWORD\r"

expect "Remove anonymous users?"
send "y\r"

expect "Disallow root login remotely?"
send "y\r"

expect "Remove test database and access to it?"
send "y\r"

expect "Reload privilege tables now?"
send "y\r"

expect eof
EOF

  echo "Creating user $DATABASE_USERNAME..."
  mariadb -u root -p"$DB_ROOT_PASSWORD" <<EOF
CREATE USER IF NOT EXISTS '$DATABASE_USERNAME'@'%' IDENTIFIED BY '$DATABASE_PASSWORD';
GRANT ALL PRIVILEGES ON *.* TO '$DATABASE_USERNAME'@'%' WITH GRANT OPTION;
FLUSH PRIVILEGES;
EOF

  echo "Restoring initial databases..."
  mariadb -u root -p"$DB_ROOT_PASSWORD" < /app/src/init.sql
  echo "Initial databases restored."

  # Shutdown MariaDB before final launch
  mariadb-admin -u root -p"$DB_ROOT_PASSWORD" shutdown
else
  echo "MariaDB already initialized, skipping initialization."
fi

# Final server launch
mariadbd-safe --user=mysql --datadir=/var/lib/mysql --skip-networking=0 --bind-address=0.0.0.0 --skip-name-resolve

