# Checklist: hardening básico

Medidas iniciais para reduzir exposição. Não substitui uma análise de risco completa.

## SSH

- [ ] Usar chaves SSH em vez de password, se adequado ao ambiente.
- [ ] Desativar `PermitRootLogin` quando houver utilizador administrativo alternativo testado.
- [ ] Desativar autenticação por password apenas depois de validar login por chave.
- [ ] Considerar porta SSH não padrão apenas como medida complementar, não como segurança principal.

## Firewall

- [ ] Listar portas realmente necessárias.
- [ ] Permitir SSH antes de ativar regras.
- [ ] Bloquear tráfego de entrada não necessário.
- [ ] Rever regras depois de instalar novos serviços.

## Fail2ban opcional

- [ ] Avaliar instalação do fail2ban em servidores expostos.
- [ ] Confirmar jail para SSH.
- [ ] Rever falsos positivos antes de aplicar regras agressivas.

## Updates

- [ ] Aplicar updates de segurança regularmente.
- [ ] Reiniciar após updates de kernel quando necessário.
- [ ] Documentar janelas de manutenção.

## Permissões

- [ ] Rever permissões de ficheiros sensíveis.
- [ ] Evitar `chmod 777`.
- [ ] Separar utilizadores por função.
- [ ] Remover utilizadores que já não precisam de acesso.

## Serviços expostos

- [ ] Verificar portas abertas com `ss -tulpen`.
- [ ] Desativar serviços não usados.
- [ ] Confirmar que bases de dados não estão expostas publicamente sem necessidade.

## Backups

- [ ] Garantir backups fora do servidor principal.
- [ ] Testar restauro periodicamente.
- [ ] Proteger credenciais de backup.

## Logs

- [ ] Rever `/var/log/auth.log` ou equivalente.
- [ ] Acompanhar falhas repetidas de login.
- [ ] Garantir rotação de logs.
