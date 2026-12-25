ARG PHP_VERSION=8.4

FROM php:${PHP_VERSION}-apache
RUN apt-get update \
  && apt-get install -y --no-install-recommends \
    libapache2-mpm-itk \
    libavif-dev libfreetype-dev libjpeg62-turbo-dev libpng-dev libwebp-dev \
    libicu-dev libzip-dev \
  && rm -rf /var/lib/apt/lists/* \
  && docker-php-ext-configure gd --with-avif --with-freetype --with-jpeg --with-webp \
  && docker-php-ext-install -j"$(nproc)" exif gd intl mysqli pdo_mysql zip \
  && a2enmod macro mpm_itk rewrite ssl \
  && cp "$PHP_INI_DIR/php.ini-production" "$PHP_INI_DIR/php.ini"
COPY hosting.ini $PHP_INI_DIR/conf.d/
COPY hosting.conf /etc/apache2/conf-enabled/
# Docker would create the base image's /var/www/html inside the mounted directory.
WORKDIR /var/www
