#!/bin/bash
set -e

service ssh start
service apache2 start

# Mantener activo
tail -f /dev/null
