FROM debian:bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive

# Instalar servicios
RUN apt-get update && apt-get install -y \
    openssh-server \
    apache2 \
    libapache2-mod-php \
    php \
    && rm -rf /var/lib/apt/lists/*

# Configurar SSH
RUN mkdir /var/run/sshd && \
    echo 'root:root' | chpasswd && \
    sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config

# Configurar Apache y PHP
RUN a2enmod php
COPY index.html /var/www/html/
COPY script_login.php /var/www/html/

# Crear directorio para logs y dar permisos
RUN mkdir -p /var/log/login && chmod 777 /var/log/login

# Script de entrada (inicia servicios)
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 22 80

ENTRYPOINT ["/entrypoint.sh"]
