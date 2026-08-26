#!/usr/bin/env bash
set -euo pipefail

mostrar_ajuda() {
  cat <<'HELP'
Uso: docker-cleanup.sh [--dry-run]

Limpa recursos Docker que normalmente são seguros de remover:
  - containers parados
  - networks não usadas
  - imagens dangling
  - cache de build

Opções:
  --dry-run   Mostra os comandos que seriam executados, sem apagar nada
  -h, --help  Mostra esta ajuda

Aviso:
  Mesmo sendo uma limpeza conservadora, confirme antes de executar em servidores críticos.
HELP
}

dry_run=0
while [[ $# -gt 0 ]]; do
  case "$1" in
    --dry-run)
      dry_run=1
      shift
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

comandos=(
  "container prune -f"
  "network prune -f"
  "image prune -f"
  "builder prune -f"
)

echo "Este script irá limpar recursos Docker não usados:"
printf '  - %s\n' "containers parados" "networks não usadas" "imagens dangling" "cache de build"
echo

echo "Comandos previstos:"
for comando in "${comandos[@]}"; do
  printf '  docker %s\n' "$comando"
done
echo

if [[ "$dry_run" -eq 1 ]]; then
  echo "Modo dry-run ativo: nenhuma alteração foi feita."
  if ! command -v docker >/dev/null 2>&1; then
    echo "Nota: Docker não foi encontrado no PATH deste ambiente."
  fi
  exit 0
fi

if ! command -v docker >/dev/null 2>&1; then
  echo "Erro: Docker não encontrado no PATH." >&2
  exit 1
fi

if ! docker info >/dev/null 2>&1; then
  echo "Erro: não foi possível comunicar com o Docker daemon." >&2
  echo "Confirme se o serviço está ativo e se o seu utilizador tem permissão." >&2
  exit 1
fi

read -r -p "Escreva LIMPAR para confirmar: " confirmacao
if [[ "$confirmacao" != "LIMPAR" ]]; then
  echo "Operação cancelada. Nenhuma alteração foi feita."
  exit 0
fi

for comando in "${comandos[@]}"; do
  read -r -a argumentos <<< "$comando"
  echo "A executar: docker $comando"
  docker "${argumentos[@]}"
done

echo "Limpeza Docker concluída."
