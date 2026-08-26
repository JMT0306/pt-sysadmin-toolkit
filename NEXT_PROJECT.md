# Próximo projeto: `vps-triage`

## One-line pitch

Um coletor Bash, apenas de leitura e sem dependências, que gera um relatório Markdown redigido para diagnosticar e partilhar o estado de uma VPS Linux.

## Target user

Developers, pequenos negócios, equipas de suporte e operadores de homelab que administram Debian/Ubuntu sem uma plataforma de observabilidade completa.

## Problem

Quando uma VPS fica lenta, sem espaço ou inacessível, a primeira recolha é repetitiva: versão do sistema, carga, memória, filesystems, serviços falhados, portas e erros recentes. Copiar outputs manualmente é lento e pode expor IPs, usernames ou hostnames numa issue.

## Why someone would star it

- Resolve uma pesquisa concreta: “how to collect Linux server diagnostics”.
- Produz em segundos um artefacto legível que pode acompanhar um ticket.
- Explica o que recolhe, não altera o sistema e redige identificadores por defeito.
- É fácil acrescentar novos coletores e fixtures sem exigir uma stack de agentes.

## MVP

1. CLI `vps-triage [--output report.md] [--no-redact] [--section NAME]`.
2. Coletores de OS/kernel, uptime/load, CPU/RAM, disco/inodes, serviços falhados, portas e resumo de logs críticos.
3. Redação por defeito de hostname, usernames, IPs públicos e endereços MAC.
4. Aviso claro antes de qualquer secção que precise de `sudo`; MVP deve funcionar sem sudo.
5. Relatório Markdown com timestamp, comandos usados, resultados e limitações.
6. Modo `--list-sections` e exit codes documentados.
7. Fixtures sintéticas para testar parsers.
8. ShellCheck, testes Bats ou Bash e CI.

## Architecture

- `bin/vps-triage`: parsing da CLI e orquestração.
- `lib/collectors/*.sh`: uma função de leitura por domínio.
- `lib/redact.sh`: filtros determinísticos e testáveis.
- `lib/render.sh`: renderização Markdown.
- Nenhuma chamada de rede e nenhuma dependência além de Bash e utilitários Linux comuns.
- Coletores indisponíveis devolvem “not available” sem interromper todo o relatório.

## Repository structure

```text
vps-triage/
├── bin/vps-triage
├── lib/collectors/
├── lib/redact.sh
├── lib/render.sh
├── tests/fixtures/
├── tests/
├── demo/
├── docs/security-model.md
├── README.md
├── CONTRIBUTING.md
└── LICENSE
```

## README structure

1. Resultado e exemplo de relatório acima da dobra.
2. Quick start de três comandos.
3. O que recolhe e o que nunca recolhe.
4. Modelo de redação e limites de segurança.
5. Exemplo antes/depois com dados reservados para documentação (`192.0.2.0/24`).
6. Compatibilidade testada.
7. Como criar um novo coletor.
8. Contribuição, roadmap e licença.

## Demo strategy

Um container Debian com carga e logs sintéticos executa `vps-triage`; em menos de 30 segundos a demo abre `report.md` e destaca os avisos de disco, serviço falhado e os campos redigidos. Gravar com VHS a partir da fixture, nunca de uma VPS real.

## First 10 issues

1. Definir contrato de output e modelo de ameaça.
2. Implementar parser CLI e `--help`.
3. Adicionar coletor de OS, kernel e uptime.
4. Adicionar coletores de memória, load, disco e inodes.
5. Adicionar serviços falhados e portas de escuta.
6. Implementar redação de hostname, usernames, IPs e MACs.
7. Criar renderizador Markdown e exemplo dourado.
8. Criar fixtures Debian/Ubuntu e testes de snapshot.
9. Adicionar container de demo e gravação VHS.
10. Documentar um guia para contribuir com coletores de outras distribuições.

## Launch checklist

- [ ] Modelo de ameaça e política de privacidade revistos.
- [ ] Todos os comandos do MVP confirmados como apenas de leitura.
- [ ] Fixtures sem dados reais e testes de redação adversariais.
- [ ] CI verde em versões suportadas de Bash.
- [ ] Demo inferior a 30 segundos.
- [ ] README mostra output real da fixture.
- [ ] Licença, contribuição, segurança e issue forms presentes.
- [ ] `v0.1.0` com changelog e checksums, se forem distribuídos arquivos.
- [ ] Descrição, topics e social preview configurados.
- [ ] Dois utilizadores externos conseguem seguir o quick start sem ajuda.
