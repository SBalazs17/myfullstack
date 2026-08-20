FROM php:8.4.8-fpm-alpine3.22

RUN apk add --no-cache \
    libpng-dev \
    libjpeg-turbo-dev \
    libzip-dev \
    jpegoptim \
    optipng \
    pngquant \
    gifsicle \
    unzip \
    curl \
    oniguruma-dev \
    libxml2-dev \
    icu-dev \
    bash \
    git \
    fish

RUN adduser -u 1000 -s /bin/fish -D phpdocker

WORKDIR /var/www/html

COPY --from=composer:2.8.9 /usr/bin/composer /usr/bin/composer

RUN docker-php-ext-configure gd --with-jpeg

RUN docker-php-ext-install \
    pdo \
    pdo_mysql \
    mbstring \
    zip \
    exif \
    pcntl \
    gd \
    bcmath \
    intl

RUN mkdir -p /home/phpdocker/.composer \
    && chown -R phpdocker:phpdocker /home/phpdocker/.composer

USER phpdocker

EXPOSE 9000

CMD ["php-fpm"]