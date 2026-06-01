# Segurança

Este toolkit contém scripts e comandos de administração de sistemas. Leia tudo antes de executar em servidores importantes.

## Avisos importantes

- Não execute scripts sem ler o conteúdo.
- Teste primeiro num ambiente controlado.
- Tenha backups antes de alterar serviços, firewall, SSH ou Docker.
- Não cole tokens, passwords, chaves privadas ou dados sensíveis em issues públicas.
- Confirme caminhos antes de usar comandos que apagam ou movem dados.

## Scripts com atenção especial

- `docker-cleanup.sh`: remove containers parados, networks não usadas, imagens dangling e cache de build após confirmação explícita.
- Exemplos com `rm`, `--delete`, firewall e SSH devem ser adaptados ao ambiente.

## Reportar problemas de segurança

Se encontrar um problema de segurança:

1. Não abra issue pública com detalhes exploráveis.
2. Contacte o mantenedor por um canal privado, se existir no perfil do GitHub.
3. Se não houver contacto privado, abra uma issue mínima sem segredos e peça canal seguro.

Use o placeholder `SEU_USERNAME` ao adaptar links e contactos para o seu repositório.
