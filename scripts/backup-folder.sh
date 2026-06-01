#!/usr/bin/env bash
set -euo pipefail

mostrar_ajuda() {
  cat <<'HELP'
Uso: backup-folder.sh ORIGEM DESTINO

Cria um backup .tar.gz de uma pasta de origem dentro da pasta de destino.
O nome do ficheiro inclui timestamp para evitar sobrescritas acidentais.

Argumentos:
  ORIGEM   Pasta que será compactada
  DESTINO  Pasta onde o ficheiro .tar.gz será criado

Exemplo:
  ./scripts/backup-folder.sh /etc ./backups
HELP
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
  mostrar_ajuda
  exit 0
fi

if [[ $# -ne 2 ]]; then
  echo "Erro: indique a pasta de origem e a pasta de destino." >&2
  mostrar_ajuda
  exit 1
fi

origem=$1
destino=$2

if [[ ! -d "$origem" ]]; then
  echo "Erro: a origem não existe ou não é uma pasta: $origem" >&2
  exit 1
fi

mkdir -p "$destino"

origem_absoluta=$(cd "$origem" && pwd)
pasta_pai=$(dirname "$origem_absoluta")
nome_pasta=$(basename "$origem_absoluta")
timestamp=$(date +"%Y%m%d-%H%M%S")
backup="${destino%/}/${nome_pasta}-${timestamp}.tar.gz"

echo "A criar backup de '$origem_absoluta' em '$backup'..."
tar -czf "$backup" -C "$pasta_pai" "$nome_pasta"

tamanho=$(du -h "$backup" | awk '{print $1}')
echo "Backup criado com sucesso: $backup"
echo "Tamanho final: $tamanho"
