FROM php:8.3-cli-bookworm

ENV COMPOSER_ALLOW_SUPERUSER=1

RUN apt-get update \
  && apt-get install -y --no-install-recommends \
    git \
    unzip \
    libicu-dev \
    libpq-dev \
    libzip-dev \
  && docker-php-ext-install intl pdo_pgsql zip \
  && rm -rf /var/lib/apt/lists/*

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /app

COPY composer.json composer.lock* ./
RUN composer install --no-interaction --no-progress --prefer-dist --no-dev --no-scripts --optimize-autoloader

COPY . .

RUN mkdir -p var/cache var/log

EXPOSE 8000

CMD ["php", "-S", "0.0.0.0:8000", "-t", "public"]
