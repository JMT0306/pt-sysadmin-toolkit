#!/usr/bin/env bash
set -euo pipefail

mostrar_ajuda() {
  cat <<'HELP'
Uso: system-info.sh

Mostra informações básicas do sistema sem precisar de sudo:
  - hostname e distro
  - kernel e uptime
  - CPU e RAM
  - discos
  - endereços IP
HELP
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
  mostrar_ajuda
  exit 0
fi

if [[ $# -ne 0 ]]; then
  echo "Erro: este script não aceita argumentos." >&2
  mostrar_ajuda
  exit 1
fi

echo "Informação do sistema"
echo "===================="
echo

echo "Hostname: $(hostname)"
if [[ -r /etc/os-release ]]; then
  # shellcheck disable=SC1091
  . /etc/os-release
  echo "Distro: ${PRETTY_NAME:-desconhecida}"
else
  echo "Distro: /etc/os-release não disponível"
fi

echo "Kernel: $(uname -srmo)"
echo "Uptime: $(uptime -p 2>/dev/null || uptime)"
echo

echo "CPU:"
if command -v lscpu >/dev/null 2>&1; then
  lscpu | awk -F: '
    /Model name|CPU\(s\)/ {
      if (linhas < 5) {
        gsub(/^[ \t]+/, "", $2)
        print "  " $1 ": " $2
        linhas++
      }
    }
  '
else
  echo "  lscpu não disponível"
fi

echo
echo "RAM:"
if command -v free >/dev/null 2>&1; then
  free -h
else
  echo "  free não disponível"
fi

echo
echo "Discos:"
df -hP -x tmpfs -x devtmpfs

echo
echo "Endereços IP:"
if command -v ip >/dev/null 2>&1; then
  ip -brief address
else
  echo "  comando ip não disponível"
fi
