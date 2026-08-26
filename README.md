# pt-sysadmin-toolkit

**Diagnostique e mantenha servidores Linux com scripts seguros, referências rápidas e checklists operacionais em português.**

[![CI](https://github.com/JMT0306/pt-sysadmin-toolkit/actions/workflows/ci.yml/badge.svg)](https://github.com/JMT0306/pt-sysadmin-toolkit/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/JMT0306/pt-sysadmin-toolkit)](https://github.com/JMT0306/pt-sysadmin-toolkit/releases)
[![License: MIT](https://img.shields.io/github/license/JMT0306/pt-sysadmin-toolkit)](LICENSE)
[![Shell: Bash](https://img.shields.io/badge/shell-Bash-4EAA25?logo=gnubash&logoColor=white)](scripts/)
[![Language: Português](https://img.shields.io/badge/docs-Portugu%C3%AAs-006600)](docs/)

Quando uma VPS fica sem espaço, uma porta não responde ou um backup precisa de ser validado, procurar comandos dispersos atrasa o diagnóstico. Este toolkit reúne seis scripts Bash, sete cheatsheets e quatro checklists para tarefas comuns de Linux, Docker, SSH, rede, logs e backups — sem esconder os comandos que serão executados.

> Base principal: Debian/Ubuntu. Muitos comandos funcionam noutras distribuições, mas nomes de pacotes e caminhos de logs podem variar.

## Quick Start

```bash
git clone https://github.com/JMT0306/pt-sysadmin-toolkit.git
cd pt-sysadmin-toolkit
chmod +x scripts/*.sh demo/demo.sh
./scripts/system-info.sh
```

Para ver uma demonstração local e não destrutiva com dados de exemplo:

```bash
./demo/demo.sh
```

## What's inside

| Recurso | O que resolve | Altera o sistema? |
| --- | --- | --- |
| [`check-disk-space.sh`](scripts/check-disk-space.sh) | Lista filesystems e destaca os que atingiram o limite definido | Não |
| [`check-open-ports.sh`](scripts/check-open-ports.sh) | Mostra portas TCP/UDP abertas com `ss` ou `netstat` | Não |
| [`system-info.sh`](scripts/system-info.sh) | Recolhe um resumo de sistema, CPU, RAM, disco e IPs | Não |
| [`nginx-log-summary.sh`](scripts/nginx-log-summary.sh) | Resume IPs, URLs e códigos HTTP de um access log | Não |
| [`backup-folder.sh`](scripts/backup-folder.sh) | Cria um arquivo `.tar.gz` com timestamp | **Sim: cria ficheiros** |
| [`docker-cleanup.sh`](scripts/docker-cleanup.sh) | Limpa recursos Docker não usados após confirmação explícita | **Sim: remove recursos** |
| [`cheatsheets/`](cheatsheets/) | Referências de Linux, Docker, Git, SSH, rede, systemd e crontab | Depende do comando |
| [`checklists/`](checklists/) | Guias para servidor novo, hardening, rede e recuperação | Depende da ação |

## Examples

```bash
# Alertar quando um filesystem tem 85% ou mais de utilização
./scripts/check-disk-space.sh --threshold 85

# Ver portas abertas; sudo revela mais informação de processos
sudo ./scripts/check-open-ports.sh

# Resumir um access log Nginx real
./scripts/nginx-log-summary.sh /var/log/nginx/access.log

# Criar um backup de /etc fora da pasta de origem
mkdir -p "$HOME/backups"
./scripts/backup-folder.sh /etc "$HOME/backups"

# Inspecionar a limpeza Docker sem remover nada
./scripts/docker-cleanup.sh --dry-run
```

Consulte [`docs/exemplos.md`](docs/exemplos.md) para percursos completos de diagnóstico.

## Use cases

- Fazer um inventário rápido de uma pequena VPS Linux.
- Investigar utilização de disco antes de uma indisponibilidade.
- Confirmar portas expostas e processos associados.
- Analisar os pedidos mais frequentes num access log Nginx.
- Rever recursos Docker antes de uma limpeza conservadora.
- Criar um backup compactado de uma pasta de configuração.
- Preparar um servidor Debian/Ubuntu com uma checklist repetível.
- Diagnosticar problemas básicos de gateway, DNS, firewall e serviço.

## Repository structure

```text
pt-sysadmin-toolkit/
├── scripts/       # Scripts Bash pequenos e focados
├── cheatsheets/   # Referências rápidas de comandos
├── checklists/    # Listas de verificação operacionais
├── docs/          # Instalação, exemplos, demo e roadmap
├── demo/          # Demo reproduzível com dados sintéticos
├── tests/         # Testes de fumo para os scripts
├── assets/        # Orientações para imagens e GIFs verificáveis
└── .github/       # CI e templates de colaboração
```

## Safety

Leia cada comando antes de o executar num servidor importante.

- `docker-cleanup.sh` é o único script que elimina recursos. O modo padrão exige escrever `LIMPAR`; use `--dry-run` primeiro. Volumes não são removidos.
- `backup-folder.sh` cria um arquivo no destino e recusa destinos dentro da origem para impedir auto-inclusão acidental.
- Os restantes scripts são apenas de leitura, embora `sudo` possa revelar informação adicional.
- Exemplos de firewall, SSH, `rm` e `rsync --delete` nos documentos são referências: adapte-os ao seu ambiente e mantenha uma sessão de recuperação.
- Este toolkit não substitui backups testados, monitorização ou uma política de segurança.

Leia [`SECURITY.md`](SECURITY.md) para reportar uma vulnerabilidade e [`docs/instalacao.md`](docs/instalacao.md) para requisitos e validações.

## Contributing

Contribuições pequenas são bem-vindas: corrigir um comando, melhorar uma mensagem de erro, adicionar uma fixture de log ou documentar outra distribuição são bons primeiros passos.

```bash
bash -n scripts/*.sh demo/*.sh tests/*.sh
shellcheck scripts/*.sh demo/*.sh tests/*.sh
bash tests/smoke.sh
```

Leia [`CONTRIBUTING.md`](CONTRIBUTING.md), abra uma issue e envie um pull request focado.

## Roadmap

- Melhorar análise de logs com saída opcional em CSV/JSON.
- Acrescentar fixtures e testes para mais formatos de Nginx.
- Documentar diferenças verificadas entre Debian, Ubuntu e outras distribuições.
- Avaliar novos scripts apenas quando mantiverem defaults seguros e escopo pequeno.

O plano detalhado está em [`docs/roadmap.md`](docs/roadmap.md).

## License

Distribuído sob a [licença MIT](LICENSE).
