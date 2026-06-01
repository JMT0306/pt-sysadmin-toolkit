# Contribuir

Obrigado pelo interesse em contribuir. O objetivo é manter o projeto simples, útil e seguro para tarefas reais de administração Linux.

## Como contribuir

1. Abra uma issue antes de mudanças grandes.
2. Faça fork do repositório.
3. Crie uma branch com nome claro, por exemplo `feat/script-backup-db`.
4. Faça alterações pequenas e fáceis de rever.
5. Teste localmente.
6. Abra um pull request com descrição objetiva.

## Estilo dos scripts

- Usar `#!/usr/bin/env bash`.
- Usar `set -euo pipefail` quando fizer sentido.
- Incluir `--help`.
- Validar argumentos de entrada.
- Escrever mensagens claras em português.
- Evitar dependências externas desnecessárias.
- Não executar ações destrutivas sem confirmação explícita.
- Adicionar avisos para comandos perigosos.
- Assumir Debian/Ubuntu como base, indicando limitações quando relevante.

## Estilo de Markdown

- Usar títulos claros.
- Preferir exemplos curtos e testáveis.
- Evitar promessas exageradas.
- Explicar riscos quando houver comandos destrutivos.
- Não copiar conteúdo de terceiros sem licença compatível.

## Como abrir issue

Inclua, quando aplicável:

- Sistema operativo e versão.
- Comando executado.
- Saída obtida.
- Resultado esperado.
- Contexto do ambiente, sem expor segredos.

## Como abrir pull request

- Explique o problema resolvido.
- Liste ficheiros alterados.
- Indique testes executados, por exemplo `bash -n scripts/*.sh`.
- Inclua notas de compatibilidade ou limitações.
