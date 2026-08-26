#!/usr/bin/env bash
set -euo pipefail

mostrar_ajuda() {
  cat <<'HELP'
Uso: nginx-log-summary.sh CAMINHO_ACCESS_LOG

Mostra um resumo simples de um access log do Nginx:
  - top 10 IPs
  - top 10 URLs
  - códigos HTTP mais comuns

Exemplo:
  ./scripts/nginx-log-summary.sh /var/log/nginx/access.log
HELP
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
  mostrar_ajuda
  exit 0
fi

if [[ $# -ne 1 ]]; then
  echo "Erro: indique o caminho para o access log do Nginx." >&2
  mostrar_ajuda
  exit 1
fi

log=$1
if [[ ! -f "$log" ]]; then
  echo "Erro: ficheiro não encontrado: $log" >&2
  exit 1
fi

if [[ ! -r "$log" ]]; then
  echo "Erro: sem permissão de leitura para: $log" >&2
  echo "Tente executar com sudo ou ajuste as permissões." >&2
  exit 1
fi

if [[ ! -s "$log" ]]; then
  echo "Resumo do log: $log"
  echo
  echo "O ficheiro está vazio; não há pedidos para resumir."
  exit 0
fi

echo "Resumo do log: $log"
echo

echo "Top 10 IPs:"
awk '{contagem[$1]++} END {for (valor in contagem) print contagem[valor], valor}' "$log" |
  sort -k1,1nr -k2,2 |
  awk 'NR <= 10 {printf "%7d %s\n", $1, $2}'

echo
echo "Top 10 URLs:"
awk -F'"' '
  $2 != "" {
    split($2, pedido, " ")
    if (pedido[2] != "") contagem[pedido[2]]++
  }
  END {for (valor in contagem) print contagem[valor], valor}
' "$log" |
  sort -k1,1nr -k2,2 |
  awk 'NR <= 10 {printf "%7d %s\n", $1, $2}'

echo
echo "Códigos HTTP mais comuns:"
awk -F'"' '
  $3 != "" {
    split($3, campos, " ")
    if (campos[1] ~ /^[0-9][0-9][0-9]$/) contagem[campos[1]]++
  }
  END {for (valor in contagem) print contagem[valor], valor}
' "$log" |
  sort -k1,1nr -k2,2 |
  awk '{printf "%7d %s\n", $1, $2}'
