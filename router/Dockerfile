FROM debian:bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive

# Instalar paquetes necesarios
RUN apt-get update && apt-get install -y \
    openssh-server \
    nftables \
    fail2ban \
    iproute2 \
    iptables \
    net-tools \
    curl \
    wget \
    vim \
    && rm -rf /var/lib/apt/lists/*

# Configurar SSH (acceso root para administración)
RUN mkdir /var/run/sshd && \
    echo 'root:root' | chpasswd && \
    sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config

# Copiar configuración de nftables
COPY nftables.conf /etc/nftables.conf

# Copiar configuración de fail2ban
COPY jail.local /etc/fail2ban/jail.local
COPY filter.d/login.conf /etc/fail2ban/filter.d/login.conf

# Copiar script de entrada
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 22

ENTRYPOINT ["/entrypoint.sh"]
