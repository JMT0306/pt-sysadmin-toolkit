#!/usr/bin/env bash
set -euo pipefail

repo_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT

fail() {
  echo "FALHOU: $1" >&2
  exit 1
}

for script in "$repo_root"/scripts/*.sh; do
  bash "$script" --help >/dev/null || fail "--help em $(basename "$script")"
done

if bash "$repo_root/scripts/check-disk-space.sh" --threshold 0 >/dev/null 2>&1; then
  fail "check-disk-space aceitou um limite inválido"
fi

mkdir -p "$test_dir/origem" "$test_dir/backups"
printf 'conteudo de teste\n' > "$test_dir/origem/ficheiro.txt"
bash "$repo_root/scripts/backup-folder.sh" "$test_dir/origem" "$test_dir/backups" >/dev/null
backup=$(find "$test_dir/backups" -maxdepth 1 -name 'origem-*.tar.gz' -print -quit)
[[ -n "$backup" ]] || fail "backup não foi criado"
tar -tzf "$backup" | grep -F 'origem/ficheiro.txt' >/dev/null || fail "backup não contém o ficheiro esperado"

if bash "$repo_root/scripts/backup-folder.sh" "$test_dir/origem" "$test_dir/origem/backups" >/dev/null 2>&1; then
  fail "backup aceitou um destino dentro da origem"
fi

cat > "$test_dir/access.log" <<'LOG'
192.0.2.10 - - [26/Aug/2026:10:00:00 +0000] "GET /health HTTP/1.1" 200 18 "-" "curl/8.0"
192.0.2.10 - - [26/Aug/2026:10:00:01 +0000] "GET /health HTTP/1.1" 200 18 "-" "curl/8.0"
198.51.100.7 - - [26/Aug/2026:10:00:02 +0000] "GET /missing HTTP/1.1" 404 150 "-" "curl/8.0"
LOG

resumo=$(bash "$repo_root/scripts/nginx-log-summary.sh" "$test_dir/access.log")
grep -F '2 192.0.2.10' <<< "$resumo" >/dev/null || fail "contagem de IP incorreta"
grep -F '2 /health' <<< "$resumo" >/dev/null || fail "contagem de URL incorreta"
grep -F '1 404' <<< "$resumo" >/dev/null || fail "contagem HTTP incorreta"

: > "$test_dir/empty.log"
bash "$repo_root/scripts/nginx-log-summary.sh" "$test_dir/empty.log" |
  grep -F 'não há pedidos' >/dev/null || fail "log vazio não foi tratado"

bash "$repo_root/scripts/docker-cleanup.sh" --dry-run |
  grep -F 'nenhuma alteração foi feita' >/dev/null || fail "dry-run Docker não confirmou segurança"

echo "OK: testes de fumo concluídos."
