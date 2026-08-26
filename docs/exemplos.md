# Exemplos de uso

Cenários práticos para usar o toolkit em servidores Debian/Ubuntu.

## Cenário: VPS cheia

1. Confirmar uso de disco:

```bash
./scripts/check-disk-space.sh -t 80
```

2. Encontrar pastas grandes:

```bash
sudo du -h --max-depth=1 /var | sort -h
```

3. Ver espaço usado pelo Docker, se aplicável:

```bash
docker system df
./scripts/docker-cleanup.sh --dry-run
```

4. Executar limpeza Docker apenas depois de confirmar:

```bash
./scripts/docker-cleanup.sh
```

## Cenário: backup de pasta

Criar backup de `/etc` para uma pasta local:

```bash
mkdir -p backups
./scripts/backup-folder.sh /etc ./backups
ls -lh backups/
```

Depois copie o backup para outro servidor ou armazenamento externo.

> O destino tem de ficar fora da origem. Esta validação evita que um arquivo seja incluído no próprio backup.

## Cenário: verificar portas abertas

```bash
./scripts/check-open-ports.sh
sudo ./scripts/check-open-ports.sh
```

Use a execução com `sudo` quando precisar ver processos de outros utilizadores.

## Cenário: limpar Docker com segurança

Ver o que será executado:

```bash
./scripts/docker-cleanup.sh --dry-run
```

Executar com confirmação explícita:

```bash
./scripts/docker-cleanup.sh
# escrever LIMPAR quando solicitado
```

## Cenário: analisar logs Nginx

```bash
./scripts/nginx-log-summary.sh /var/log/nginx/access.log
```

O relatório mostra IPs mais frequentes, URLs mais acedidas e códigos HTTP mais comuns. Para logs comprimidos, descomprima para um ficheiro temporário antes de analisar.

Para experimentar sem usar logs reais:

```bash
./demo/demo.sh
```

## Cenário: inventário rápido do sistema

```bash
./scripts/system-info.sh
```

Útil antes de abrir uma issue interna, documentar uma VPS ou comparar ambientes.
