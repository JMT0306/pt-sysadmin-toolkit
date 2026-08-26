# Instalação

Este projeto não precisa de instalação complexa. Basta clonar o repositório e dar permissão de execução aos scripts.

## Clonar o repositório

```bash
git clone https://github.com/JMT0306/pt-sysadmin-toolkit.git
cd pt-sysadmin-toolkit
```

## Dar permissões aos scripts

```bash
chmod +x scripts/*.sh
```

## Correr cada script

```bash
./scripts/check-disk-space.sh
./scripts/check-disk-space.sh -t 85

./scripts/backup-folder.sh /caminho/origem ./backups

./scripts/check-open-ports.sh
sudo ./scripts/check-open-ports.sh

./scripts/docker-cleanup.sh --dry-run
./scripts/docker-cleanup.sh

./scripts/nginx-log-summary.sh /var/log/nginx/access.log

./scripts/system-info.sh
```

## Notas para Debian/Ubuntu

- `ss` vem normalmente do pacote `iproute2`.
- `netstat` vem do pacote `net-tools`, caso precise de fallback.
- Logs comuns:
  - `/var/log/syslog`
  - `/var/log/auth.log`
  - `/var/log/nginx/access.log`
- Alguns comandos mostram mais detalhe com `sudo`, por exemplo portas associadas a processos de outros utilizadores.

## Testes rápidos

```bash
bash -n scripts/*.sh demo/*.sh tests/*.sh
shellcheck scripts/*.sh demo/*.sh tests/*.sh
bash tests/smoke.sh
```

O ShellCheck é recomendado para contribuir, mas não é necessário para usar os scripts. Em Debian/Ubuntu pode ser instalado com `sudo apt install shellcheck`.
