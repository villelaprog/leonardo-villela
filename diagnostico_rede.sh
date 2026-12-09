#!/bin/bash

# Compatibilidade: o script foi movido para a pasta redes.
exec "$(dirname "$0")/redes/diagnostico_rede.sh" "$@"
