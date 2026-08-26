#!/usr/bin/env bash
set -euo pipefail

repo_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
demo_dir=$(mktemp -d)
trap 'rm -rf "$demo_dir"' EXIT

mkdir -p "$demo_dir/origem" "$demo_dir/backups"
printf 'configuracao=demo\n' > "$demo_dir/origem/app.conf"

cat > "$demo_dir/access.log" <<'LOG'
192.0.2.10 - - [26/Aug/2026:10:00:00 +0000] "GET /health HTTP/1.1" 200 18 "-" "curl/8.0"
192.0.2.10 - - [26/Aug/2026:10:00:01 +0000] "GET /health HTTP/1.1" 200 18 "-" "curl/8.0"
198.51.100.7 - - [26/Aug/2026:10:00:02 +0000] "GET /docs HTTP/1.1" 200 512 "-" "Mozilla/5.0"
203.0.113.4 - - [26/Aug/2026:10:00:03 +0000] "GET /missing HTTP/1.1" 404 150 "-" "Mozilla/5.0"
LOG

section() {
  printf '\n\033[1;36m%s\033[0m\n' "$1"
  printf '%*s\n' "${#1}" '' | tr ' ' '-'
}

section "1. Analisar um access log Nginx"
"$repo_root/scripts/nginx-log-summary.sh" "$demo_dir/access.log"

section "2. Preparar uma limpeza Docker segura"
"$repo_root/scripts/docker-cleanup.sh" --dry-run

section "3. Criar um backup de exemplo"
"$repo_root/scripts/backup-folder.sh" "$demo_dir/origem" "$demo_dir/backups"

section "Demo concluída"
echo "Todos os dados foram criados numa pasta temporária e serão removidos agora."
