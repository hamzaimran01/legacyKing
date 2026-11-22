FROM php:8.2-apache
RUN apt-get update && apt-get install -y libpng-dev libzip-dev libicu-dev \
 && docker-php-ext-install mysqli gd gettext zip intl