#!/usr/bin/env bash
set -euo pipefail

mostrar_ajuda() {
  cat <<'HELP'
Uso: check-disk-space.sh [-t LIMITE]

Mostra o uso de disco por filesystem e alerta quando algum filesystem passa o limite.

Opções:
  -t LIMITE   Percentagem de alerta, entre 1 e 100. Padrão: 80
  -h, --help  Mostra esta ajuda

Exemplo:
  ./scripts/check-disk-space.sh -t 85
HELP
}

limite=80

while [[ $# -gt 0 ]]; do
  case "$1" in
    -t|--threshold)
      if [[ $# -lt 2 || ! "$2" =~ ^[0-9]+$ || "$2" -lt 1 || "$2" -gt 100 ]]; then
        echo "Erro: o limite deve ser um número entre 1 e 100." >&2
        exit 1
      fi
      limite="$2"
      shift 2
      ;;
    -h|--help)
      mostrar_ajuda
      exit 0
      ;;
    *)
      echo "Erro: opção desconhecida: $1" >&2
      mostrar_ajuda
      exit 1
      ;;
  esac
done

echo "Uso de disco por filesystem (limite de alerta: ${limite}%):"
echo

df -hP -x tmpfs -x devtmpfs

echo
alerta=0
while read -r filesystem tamanho usado _disponivel percentagem montagem; do
  uso=${percentagem%%%}
  if [[ "$uso" =~ ^[0-9]+$ && "$uso" -ge "$limite" ]]; then
    echo "ALERTA: ${filesystem} montado em ${montagem} está com ${percentagem} usado (${usado}/${tamanho})."
    alerta=1
  fi
done < <(df -hP -x tmpfs -x devtmpfs | awk 'NR > 1 {print $1, $2, $3, $4, $5, $6}')

if [[ "$alerta" -eq 0 ]]; then
  echo "OK: nenhum filesystem passou o limite definido."
fi
