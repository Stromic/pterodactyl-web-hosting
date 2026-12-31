# ----------------------------------
# Pterodactyl Webserver
# Environment: Alpine
# ----------------------------------

FROM alpine:latest

RUN apk --update add --no-cache \
    ca-certificates \
    apache2 \
    apache2-proxy \
    redis \
    php83 \
    php83-redis \
    php83-opcache \
    php83-fpm \
    php83-soap \
    php83-openssl \
    php83-gmp \
    php83-pdo_odbc \
    php83-json \
    php83-dom \
    php83-pdo \
    php83-zip \
    php83-mysqli \
    php83-sqlite3 \
    php83-apcu \
    php83-pdo_pgsql \
    php83-bcmath \
    php83-gd \
    php83-odbc \
    php83-pdo_mysql \
    php83-pdo_sqlite \
    php83-gettext \
    php83-xmlreader \
    php83-simplexml \
    php83-bz2 \
    php83-iconv \
    php83-pdo_dblib \
    php83-curl \
    php83-ctype \
    php83-phar \
    php83-fileinfo \
    php83-mbstring \
    php83-tokenizer \
    php83-pecl-imagick \
    imagemagick \
    imagemagick-heic \
    libheif \
    libheif-aom \
    libheif-x265 \
    && adduser --disabled-password --home /home/container container

USER container
ENV USER=container
ENV HOME=/home/container

WORKDIR /home/container

COPY default_files /usr/local/default_files
COPY ./entrypoint.sh /entrypoint.sh

CMD ["/bin/ash", "/entrypoint.sh"]
