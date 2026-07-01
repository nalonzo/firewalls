#!/bin/bash
set -e

# Habilitar el reenvío de paquetes (IP forwarding)
echo 1 > /proc/sys/net/ipv4/ip_forward

# Cargar módulos necesarios para nftables (opcional)
modprobe nft_nat || true
modprobe nft_chain_nat || true

# Cargar reglas de nftables
nft -f /etc/nftables.conf || echo "Error al cargar nftables"

# Iniciar SSH
service ssh start

# Iniciar fail2ban
service fail2ban start

# Mantener el contenedor activo
tail -f /dev/null

#Para habilitar ruteo a otros hosts con otros contenedores
#ip route add 172.20.2.0/24 via <IP_del_otro_host>
