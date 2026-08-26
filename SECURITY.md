# Política de segurança

## Versões suportadas

Enquanto o projeto estiver na série `0.x`, apenas a versão mais recente recebe correções. O toolkit é uma coleção de scripts e referências, não um serviço com suporte contínuo.

## Reportar uma vulnerabilidade

Não publique detalhes exploráveis, credenciais, chaves, logs privados ou dados de servidores numa issue.

1. Use o formulário **Report a vulnerability** em [GitHub Security Advisories](https://github.com/JMT0306/pt-sysadmin-toolkit/security/advisories/new).
2. Inclua o script afetado, impacto, passos mínimos para reproduzir e uma mitigação, se conhecida.
3. Use apenas dados sintéticos e remova informação identificável.

Se o formulário privado não estiver disponível, abra uma issue sem detalhes técnicos e peça ao mantenedor um canal privado. Será feito um esforço razoável para confirmar a receção e avaliar o problema, sem prometer um prazo fixo.

## Modelo de segurança

- `docker-cleanup.sh` remove containers parados, networks não usadas, imagens dangling e cache de build apenas depois de confirmação. Não remove volumes.
- `backup-folder.sh` cria ficheiros e recusa um destino dentro da origem.
- Os outros scripts do diretório `scripts/` são apenas de leitura.
- Cheatsheets e checklists incluem comandos administrativos que devem ser adaptados e revistos antes de executar.

Leia os scripts, teste num ambiente controlado e mantenha um caminho de recuperação antes de alterar SSH, firewall, armazenamento ou serviços.
