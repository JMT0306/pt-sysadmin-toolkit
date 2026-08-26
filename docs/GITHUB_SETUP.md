# Configuração recomendada no GitHub

Valores preparados para `JMT0306/pt-sysadmin-toolkit`.

## Description

```text
Scripts Bash, cheatsheets e checklists em português para diagnosticar e manter servidores Linux, Docker, SSH, rede, backups e logs.
```

O texto tem menos de 160 caracteres e descreve apenas conteúdo existente.

## Topics

```text
linux
sysadmin
bash
shell
devops
docker
ssh
networking
homelab
ubuntu
debian
cheatsheet
troubleshooting
```

## Homepage

Deixar vazio até existir uma página publicada e mantida. O README é atualmente a melhor landing page.

## Social preview

Criar uma imagem 1280 × 640 com:

- nome `pt-sysadmin-toolkit`;
- frase curta “Linux diagnostics, checklists and safe Bash helpers — in Portuguese”;
- três sinais visuais retirados da demo real: log Nginx, `--dry-run` Docker e backup;
- contraste alto e texto legível em tamanho pequeno.

Não usar métricas, marcas de empresas, screenshots de produção ou output fabricado. O GIF deve ser gravado com [`../demo/demo.tape`](../demo/demo.tape) e revisto antes de entrar no README.

## Opções do repositório

- Ativar **Issues**.
- Ativar **Discussions** para dúvidas de utilização.
- Ativar **Private vulnerability reporting** para o fluxo indicado em `SECURITY.md`.
- Manter a branch predefinida como `main`.
- Depois de o primeiro CI passar, proteger `main` exigindo o workflow `CI` em pull requests, se isso não bloquear a manutenção individual.

## Repositórios fixados no perfil

Ordem recomendada:

1. `pt-sysadmin-toolkit` — fixar agora.
2. `ASTROAZOR` — fixar depois de mover o conteúdo para a raiz, completar os notebooks anunciados e adicionar licença/CI.
3. `AI_OCR_SOL` — fixar apenas depois de remover caminhos locais, definir dependências e apresentar um fluxo único reproduzível.

Até esses dois projetos atingirem esse nível, é preferível ter apenas o toolkit fixado a dar destaque a projetos incompletos.
