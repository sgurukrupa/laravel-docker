FROM node:26-alpine3.25

WORKDIR /source-code

RUN apk add bash curl

# PHP and Composer for Laravel
RUN /bin/bash -c "$(curl -fsSL https://php.new/install/linux/8.5)"
ENV PATH="$PATH:/root/.config/herd-lite/bin"

# TODO bust cache dynamically
RUN curl -fsSL https://laravel.com/install.sh | sh
