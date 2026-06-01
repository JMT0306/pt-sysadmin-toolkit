# Checklist: backup e recuperação

Backups só são úteis quando é possível restaurar. Planeie e teste.

## O que guardar

- [ ] Código e configuração.
- [ ] Bases de dados.
- [ ] Uploads e ficheiros de utilizadores.
- [ ] Certificados e chaves, com proteção adequada.
- [ ] Documentação de recuperação.

## Frequência

- [ ] Definir RPO aceitável: quanto dado pode ser perdido.
- [ ] Definir periodicidade por tipo de dado.
- [ ] Agendar backups fora dos picos de carga.

## Destino

- [ ] Guardar cópia fora do servidor principal.
- [ ] Confirmar espaço disponível no destino.
- [ ] Proteger credenciais de acesso ao destino.

## Encriptação opcional

- [ ] Avaliar encriptação para dados sensíveis.
- [ ] Guardar chaves de forma segura.
- [ ] Testar restauro com dados encriptados.

## Teste de restauro

- [ ] Restaurar ficheiro pequeno regularmente.
- [ ] Restaurar base de dados em ambiente de teste.
- [ ] Medir tempo de recuperação.

## Retenção

- [ ] Definir quantos backups diários, semanais e mensais manter.
- [ ] Automatizar remoção de backups antigos com cuidado.
- [ ] Evitar apagar a única cópia válida.

## Logs

- [ ] Registar sucesso ou falha de cada backup.
- [ ] Enviar alerta em caso de falha, se possível.
- [ ] Rever logs periodicamente.

## Documentação

- [ ] Documentar comandos de backup.
- [ ] Documentar passos de restauro.
- [ ] Documentar contactos e credenciais necessárias de forma segura.
