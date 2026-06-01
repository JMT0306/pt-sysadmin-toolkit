# Cheatsheet: comandos Linux

Referência rápida para Debian/Ubuntu e outras distribuições Linux comuns.

## Navegação

```bash
pwd                 # mostrar diretório atual
ls -lah             # listar ficheiros com detalhes
cd /var/log         # entrar numa pasta
cd -                # voltar ao diretório anterior
```

## Ficheiros

```bash
touch ficheiro.txt          # criar ficheiro vazio
cp origem destino           # copiar
cp -a pasta backup-pasta     # copiar preservando atributos
mv antigo novo              # mover ou renomear
rm ficheiro                 # remover ficheiro
rm -r pasta                 # remover pasta recursivamente; use com cuidado
```

> Aviso: confirme sempre o caminho antes de usar `rm -r`, especialmente com sudo.

## Permissões

```bash
chmod 644 ficheiro          # leitura para todos, escrita para dono
chmod 755 script.sh         # executável para todos
chown user:grupo ficheiro   # alterar dono e grupo
stat ficheiro               # ver permissões detalhadas
```

## Processos

```bash
ps aux                      # listar processos
ps aux | grep nginx         # procurar processo
top                         # monitorização interativa
kill PID                    # terminar processo
kill -9 PID                 # forçar término; usar só se necessário
```

## Discos

```bash
df -h                       # uso de filesystems
du -sh /var/log             # tamanho de uma pasta
lsblk                       # discos e partições
mount                       # mounts ativos
```

## Logs

```bash
journalctl -xe              # eventos recentes do systemd
journalctl -u nginx         # logs de um serviço
tail -f /var/log/syslog     # acompanhar log em tempo real
less /var/log/auth.log      # ler log com paginação
```

## Pesquisa

```bash
find /etc -name "*.conf"    # procurar por nome
find /var/log -type f -size +100M
rg "erro" /var/log          # pesquisar texto, se ripgrep estiver instalado
grep -R "erro" /var/log     # alternativa comum, pode ser lenta
```

## Compressão

```bash
tar -czf backup.tar.gz pasta/       # criar tar.gz
tar -xzf backup.tar.gz              # extrair tar.gz
gzip ficheiro.log                   # comprimir ficheiro
gunzip ficheiro.log.gz              # descomprimir
```

## Utilizadores e grupos

```bash
adduser maria               # criar utilizador no Debian/Ubuntu
usermod -aG sudo maria      # adicionar ao grupo sudo
groups maria                # ver grupos
passwd maria                # alterar password
id maria                    # UID, GID e grupos
```
