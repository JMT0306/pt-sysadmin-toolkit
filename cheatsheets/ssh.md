# Cheatsheet: SSH

## Ligação básica

```bash
ssh utilizador@servidor
ssh -p 2222 utilizador@servidor
```

## Chaves SSH

```bash
ssh-keygen -t ed25519 -C "email@example.com"
ssh-copy-id utilizador@servidor
ssh -i ~/.ssh/id_ed25519 utilizador@servidor
```

## Config file

Edite `~/.ssh/config`:

```sshconfig
Host minha-vps
  HostName 203.0.113.10
  User ubuntu
  Port 22
  IdentityFile ~/.ssh/id_ed25519
```

Depois use:

```bash
ssh minha-vps
```

## Cópia com scp

```bash
scp ficheiro.txt utilizador@servidor:/tmp/
scp -r pasta utilizador@servidor:/tmp/
scp utilizador@servidor:/var/log/syslog ./syslog
```

## rsync por SSH

```bash
rsync -avz pasta/ utilizador@servidor:/backup/pasta/
rsync -avz --delete pasta/ utilizador@servidor:/backup/pasta/
```

> Aviso: `--delete` apaga no destino ficheiros que já não existem na origem.

## Port forwarding

```bash
ssh -L 8080:127.0.0.1:80 utilizador@servidor
ssh -L 5433:127.0.0.1:5432 utilizador@servidor
```

## Permissões corretas

```bash
chmod 700 ~/.ssh
chmod 600 ~/.ssh/id_ed25519
chmod 644 ~/.ssh/id_ed25519.pub
chmod 600 ~/.ssh/config
```
