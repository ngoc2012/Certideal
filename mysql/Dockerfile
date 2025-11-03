FROM alpine:latest

RUN apk update && \
    apk add --no-cache mysql mysql-client expect \
    shadow \
    && rm -rf /var/cache/apk/*

# RUN addgroup mysql
# RUN adduser -D -G mysql mysql

WORKDIR /app

RUN mkdir -p /app/data
RUN mkdir -p /app/src

COPY src/mysql.sh ./src/
COPY src/init.sql ./src/
RUN chmod +x ./src/mysql.sh


# Set host UID/GID as build ARGs
ARG HOST_UID=1000
ARG HOST_GID=1000

# Create group with HOST_GID
RUN groupmod -g $HOST_GID mysql || groupadd -g $HOST_GID mysql

# Modify mysql user to have HOST_UID and assign to the same group
RUN usermod -u $HOST_UID -g $HOST_GID mysql

EXPOSE 3306

ENTRYPOINT [ "/app/src/mysql.sh" ]