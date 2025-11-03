FROM webdevops/php-apache:5.6

# Enable Apache mod_rewrite
RUN a2enmod rewrite

# Replace Debian repos with archive and remove stretch-updates/security
RUN sed -i 's|deb.debian.org|archive.debian.org|g' /etc/apt/sources.list \
    && sed -i 's|security.debian.org|archive.debian.org|g' /etc/apt/sources.list \
    && sed -i '/stretch-updates/d' /etc/apt/sources.list \
    && echo 'Acquire::Check-Valid-Until "false";' > /etc/apt/apt.conf.d/99no-check-valid-until

# Update apt
RUN apt-get update

# Install required system packages for PHP extensions
RUN apt-get update && apt-get install -y \
    unzip git wget \
    libpng-dev libjpeg62-turbo-dev libfreetype6-dev \
    libicu-dev libxml2-dev libzip-dev \
    libcurl4-openssl-dev libssh2-1-dev libmemcached-dev \
    libmcrypt-dev build-essential pkg-config

# Configure GD
RUN docker-php-ext-configure gd \
        --with-freetype-dir=/usr/include/ \
        --with-jpeg-dir=/usr/include/

# Install PHP extensions
RUN docker-php-ext-install \
    mysqli pdo_mysql intl mbstring gd zip soap bcmath opcache \
    curl xmlrpc json mcrypt

# Install SSH2 extension via PECL
RUN pecl install ssh2-0.13 \
    && docker-php-ext-enable ssh2

# Optional: memcached and xdebug
RUN pecl install memcached-3.2.0 xdebug-2.5.5 \
    && docker-php-ext-enable memcached xdebug

# Clean up apt cache
RUN apt-get clean && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# # Download PrestaShop 1.6.1.24
# RUN wget -q https://github.com/PrestaShop/PrestaShop/releases/download/1.6.1.24/prestashop_1.6.1.24.zip \
#     && unzip prestashop_1.6.1.24.zip -d . \
#     && rm prestashop_1.6.1.24.zip

# Set ownership and permissions
RUN chown -R application:application /app \
    && chmod -R 755 /app

# Expose HTTP port
EXPOSE 80
