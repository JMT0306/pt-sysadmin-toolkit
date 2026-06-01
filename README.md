# pt-sysadmin-toolkit

![Shell](https://img.shields.io/badge/shell-bash-4EAA25?logo=gnubash&logoColor=white)
![Linux](https://img.shields.io/badge/linux-Debian%2FUbuntu-A81D33?logo=debian&logoColor=white)
![Licença](https://img.shields.io/badge/licen%C3%A7a-MIT-blue)

Toolkit em português com scripts, cheatsheets e checklists para administração Linux, Docker, SSH, backups, logs, rede e troubleshooting.

O foco é ser simples, prático e útil para tarefas reais de suporte e administração de servidores pequenos, sem prometer automatização mágica nem substituir leitura crítica dos comandos.

## Para quem é este toolkit

- Técnicos de suporte que trabalham com servidores Linux.
- Administradores de sistemas júnior.
- Estudantes de redes, sistemas e DevOps.
- Pessoas com homelab.
- Developers que mantêm VPS pequenas.
- Qualquer pessoa que queira uma referência rápida em português.

## Funcionalidades

- Scripts Bash com validação básica, mensagens claras e `--help`.
- Cheatsheets objetivos para Linux, Docker, Git, SSH, redes, systemd e crontab.
- Checklists para novo servidor, hardening básico, backups e troubleshooting de rede.
- Documentação com instalação, exemplos e roadmap.
- Templates de issues e pull requests para GitHub.
- Licença MIT.

## Instalação rápida

```bash
git clone https://github.com/SEU_USERNAME/pt-sysadmin-toolkit.git
cd pt-sysadmin-toolkit
chmod +x scripts/*.sh
```

> Base assumida: Debian/Ubuntu. Muitos comandos também funcionam noutras distribuições Linux, mas os nomes de pacotes e localizações de logs podem variar.

## Exemplos de uso dos scripts

```bash
# Ver uso de disco e alertar acima de 80%
./scripts/check-disk-space.sh

# Ver uso de disco com limite personalizado
./scripts/check-disk-space.sh -t 90

# Criar backup compactado de uma pasta
./scripts/backup-folder.sh /etc ./backups

# Ver portas abertas e processos associados
./scripts/check-open-ports.sh

# Simular limpeza Docker sem apagar nada
./scripts/docker-cleanup.sh --dry-run

# Limpar recursos Docker não usados, com confirmação explícita
./scripts/docker-cleanup.sh

# Resumir um access log do Nginx
./scripts/nginx-log-summary.sh /var/log/nginx/access.log

# Mostrar informação básica do sistema
./scripts/system-info.sh
```

## Estrutura do repositório

```text
pt-sysadmin-toolkit/
├── scripts/       # Scripts Bash práticos
├── cheatsheets/   # Referências rápidas de comandos
├── checklists/    # Listas de verificação operacionais
├── docs/          # Instalação, exemplos e roadmap
├── .github/       # Templates de issues e pull requests
├── README.md
├── CONTRIBUTING.md
├── SECURITY.md
├── CHANGELOG.md
└── LICENSE
```

## Scripts incluídos

| Script | Função |
| --- | --- |
| `check-disk-space.sh` | Mostra uso de disco e alerta acima de um limite. |
| `backup-folder.sh` | Cria backup `.tar.gz` com timestamp. |
| `check-open-ports.sh` | Lista portas abertas com `ss` ou `netstat`. |
| `docker-cleanup.sh` | Limpa recursos Docker não usados com confirmação. |
| `nginx-log-summary.sh` | Resume IPs, URLs e códigos HTTP de logs Nginx. |
| `system-info.sh` | Mostra dados básicos do sistema sem sudo. |

## Avisos de segurança

- Leia qualquer script antes de executar em produção.
- Teste primeiro em ambiente controlado ou numa VPS descartável.
- O script `docker-cleanup.sh` remove recursos Docker não usados e exige confirmação explícita.
- Comandos com `sudo`, firewall, SSH e backups podem causar indisponibilidade se forem usados sem contexto.
- Este repositório é uma referência prática; a responsabilidade pela execução é de quem administra o sistema.

## Porque este projeto existe

Muitos materiais de administração Linux estão dispersos, em inglês ou demasiado teóricos para quem precisa resolver problemas simples com rapidez. Este projeto junta comandos, scripts e checklists em português para ajudar a diagnosticar, documentar e operar servidores Linux de forma mais consistente.

## Como contribuir

Contribuições são bem-vindas quando melhoram utilidade, clareza ou segurança:

1. Abra uma issue a explicar o problema ou sugestão.
2. Faça um fork do repositório.
3. Crie uma branch pequena e objetiva.
4. Teste scripts com `bash -n` e, se possível, `shellcheck`.
5. Abra um pull request usando o template.

Leia [`CONTRIBUTING.md`](CONTRIBUTING.md) antes de enviar alterações.

## Roadmap

- `v0.1.0`: primeira versão com scripts, cheatsheets, checklists e documentação base.
- `v0.2.0`: melhorias nos scripts de logs e exemplos de análise.
- `v0.3.0`: scripts opcionais para PostgreSQL/MySQL.
- `v0.4.0`: exemplos com systemd timers para tarefas recorrentes.

Veja detalhes em [`docs/roadmap.md`](docs/roadmap.md).

## Sugestões de topics para GitHub

```text
linux
sysadmin
bash
shell
docker
networking
devops
portuguese
cheatsheet
homelab
ubuntu
debian
ssh
backup
troubleshooting
```

## Licença

Distribuído sob a licença MIT. Consulte [`LICENSE`](LICENSE).

## Descrição curta sugerida para GitHub

> Toolkit em português com scripts, cheatsheets e checklists para administração Linux, Docker, SSH, backups, logs e troubleshooting.

## Mensagem curta para LinkedIn

Publiquei um toolkit em português para tarefas práticas de administração Linux: scripts Bash, cheatsheets e checklists sobre Docker, SSH, backups, logs, rede e troubleshooting. A ideia é ajudar técnicos, estudantes, homelabbers e developers que gerem VPS pequenas a terem uma referência simples e reutilizável.
