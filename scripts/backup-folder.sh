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

O script recusa destinos dentro da origem para evitar incluir o backup
no próprio arquivo.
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

for dependencia in tar realpath; do
  if ! command -v "$dependencia" >/dev/null 2>&1; then
    echo "Erro: o comando '$dependencia' não foi encontrado no PATH." >&2
    exit 1
  fi
done

if [[ ! -d "$origem" ]]; then
  echo "Erro: a origem não existe ou não é uma pasta: $origem" >&2
  exit 1
fi

origem_absoluta=$(realpath -- "$origem")
destino_absoluto=$(realpath -m -- "$destino")

case "${destino_absoluto}/" in
  "${origem_absoluta}/"*)
    echo "Erro: o destino não pode ficar dentro da pasta de origem." >&2
    echo "Escolha um destino fora de: $origem_absoluta" >&2
    exit 1
    ;;
esac

mkdir -p "$destino_absoluto"

pasta_pai=$(dirname "$origem_absoluta")
nome_pasta=$(basename "$origem_absoluta")
timestamp=$(date +"%Y%m%d-%H%M%S")
backup="${destino_absoluto%/}/${nome_pasta}-${timestamp}.tar.gz"

echo "A criar backup de '$origem_absoluta' em '$backup'..."
tar -czf "$backup" -C "$pasta_pai" "$nome_pasta"

tamanho=$(du -h "$backup" | awk '{print $1}')
echo "Backup criado com sucesso: $backup"
echo "Tamanho final: $tamanho"
