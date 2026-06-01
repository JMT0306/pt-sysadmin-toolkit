#!/usr/bin/env bash
set -euo pipefail

mostrar_ajuda() {
  cat <<'HELP'
Uso: check-open-ports.sh

Mostra portas TCP/UDP abertas e processos associados.
Usa 'ss -tulpen' quando disponível; se não existir, tenta 'netstat -tulpen'.

Nota:
  Execute com sudo para ver mais detalhes de processos pertencentes a outros utilizadores.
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

echo "Portas abertas no sistema:"
echo "Aviso: use sudo se precisar de detalhes completos de processos."
echo

if command -v ss >/dev/null 2>&1; then
  ss -tulpen
elif command -v netstat >/dev/null 2>&1; then
  netstat -tulpen
else
  echo "Erro: nem 'ss' nem 'netstat' foram encontrados." >&2
  echo "Em Debian/Ubuntu, instale iproute2 para 'ss' ou net-tools para 'netstat'." >&2
  exit 1
fi
