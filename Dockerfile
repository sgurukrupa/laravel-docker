FROM node:26-alpine3.25

WORKDIR /source-code

RUN apk add bash curl

# Install PHP and Composer for Laravel, Haribol
RUN /bin/bash -c "$(curl -fsSL https://php.new/install/linux/8.5)"

# php, composer and other tools added to path, Haribol
ENV PATH="$PATH:/root/.config/herd-lite/bin"

# TODO bust cache dynamically
RUN curl -fsSL https://laravel.com/install.sh | sh
