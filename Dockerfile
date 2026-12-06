# Use PHP 8.3 (or 8.4 if using Magento 2.4.8+)
FROM php:8.4-fpm

# Copy your custom www.conf to the appropriate location
COPY ./www.conf /usr/local/etc/php-fpm.d/www.conf

# Ensure /run/php exists and is writable by the www-data user
RUN mkdir -p /run/php && chown -R www-data:www-data /run/php

# Install system dependencies and compile all PHP extensions in a single layer
RUN apt-get update && apt-get install -y --no-install-recommends \
    libfreetype6-dev \
    libjpeg62-turbo-dev \
    libpng-dev \
    libwebp-dev \
    libicu-dev \
    libzip-dev \
    libxslt1-dev \
    libssl-dev \
    && docker-php-ext-configure gd --with-freetype --with-jpeg --with-webp \
    && docker-php-ext-install -j$(nproc) \
        gd \
        intl \
        zip \
        xsl \
        pdo_mysql \
        bcmath \
        sockets \
        soap \
        ftp \
        opcache \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*
