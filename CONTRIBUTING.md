# Contribuir

Obrigado por ajudar a tornar o `pt-sysadmin-toolkit` mais claro, seguro e útil. Alterações pequenas e verificáveis são mais fáceis de rever e manter.

## Antes de começar

- Pesquise as issues existentes para evitar duplicados.
- Abra uma issue antes de uma alteração grande ou de um novo script.
- Nunca inclua logs de produção sem remover IPs, hosts, usernames, tokens e outros dados sensíveis.
- Mantenha Debian/Ubuntu como base documentada; indique quando um comando depende de outra distribuição.

Boas primeiras contribuições incluem corrigir documentação, melhorar mensagens de erro, adicionar fixtures de logs sem dados reais e documentar diferenças entre distribuições.

## Preparar o projeto

```bash
git clone https://github.com/JMT0306/pt-sysadmin-toolkit.git
cd pt-sysadmin-toolkit
chmod +x scripts/*.sh demo/demo.sh tests/smoke.sh
```

Não existem dependências de runtime além das ferramentas indicadas por cada script. Para desenvolvimento, instale Bash e ShellCheck.

## Regras para scripts

- Use `#!/usr/bin/env bash` e sintaxe compatível com Bash.
- Use `set -euo pipefail` quando não alterar o comportamento esperado.
- Implemente `-h` e `--help` e valide todos os argumentos.
- Prefira defaults apenas de leitura e `--dry-run` para ações destrutivas.
- Exija confirmação explícita antes de remover recursos.
- Evite `eval`, dependências desnecessárias e parsing frágil de output humano.
- Escreva erros acionáveis em `stderr` e devolva um exit code diferente de zero.
- Comente decisões ou riscos; não traduza o código inteiro em comentários.

## Validar alterações

Execute a partir da raiz:

```bash
bash -n scripts/*.sh demo/*.sh tests/*.sh
shellcheck scripts/*.sh demo/*.sh tests/*.sh
bash tests/smoke.sh
```

Se alterar um script, teste também o caminho feliz, argumentos inválidos, `--help` e um input vazio quando aplicável. Nunca use um servidor de produção como ambiente de teste.

## Pull requests

1. Crie uma branch curta, por exemplo `fix/empty-nginx-log`.
2. Faça commits focados.
3. Atualize documentação e testes quando o comportamento mudar.
4. Preencha o template do pull request e indique exatamente o que executou.
5. Confirme que o CI está verde.

Ao contribuir, aceita que a sua alteração seja distribuída sob a [licença MIT](LICENSE).
