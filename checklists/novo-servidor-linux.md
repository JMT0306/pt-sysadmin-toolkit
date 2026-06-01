# Checklist: novo servidor Linux

Checklist inicial para Debian/Ubuntu. Ajuste conforme a política da equipa e o ambiente.

## Sistema base

- [ ] Confirmar hostname correto.
- [ ] Atualizar lista de pacotes com `sudo apt update`.
- [ ] Atualizar sistema com `sudo apt upgrade`.
- [ ] Reiniciar se houver atualização de kernel.
- [ ] Definir timezone com `sudo timedatectl set-timezone Europe/Lisbon` ou outro fuso adequado.

## Utilizadores e sudo

- [ ] Criar utilizador administrativo com `sudo adduser NOME`.
- [ ] Adicionar ao grupo sudo com `sudo usermod -aG sudo NOME`.
- [ ] Testar login do novo utilizador antes de fechar a sessão atual.
- [ ] Guardar método de recuperação de acesso.

## SSH

- [ ] Copiar chave SSH para o utilizador correto.
- [ ] Testar login por chave.
- [ ] Rever `/etc/ssh/sshd_config`.
- [ ] Desativar login root por SSH se adequado.
- [ ] Reiniciar SSH com cuidado e manter uma sessão aberta de reserva.

## Firewall

- [ ] Listar serviços necessários.
- [ ] Permitir SSH antes de ativar firewall.
- [ ] Ativar UFW ou firewall equivalente.
- [ ] Confirmar que apenas portas necessárias estão expostas.

## Backups

- [ ] Definir o que será guardado.
- [ ] Definir destino local/remoto.
- [ ] Criar primeiro backup.
- [ ] Testar restauro de um ficheiro pequeno.

## Monitorização básica

- [ ] Verificar disco com `df -h`.
- [ ] Verificar RAM com `free -h`.
- [ ] Verificar processos com `ps aux` ou `top`.
- [ ] Definir alertas simples, se aplicável.

## Logs

- [ ] Confirmar localização dos logs relevantes.
- [ ] Verificar `journalctl -xe`.
- [ ] Confirmar rotação de logs com logrotate.

## Updates automáticos

- [ ] Avaliar `unattended-upgrades`.
- [ ] Configurar janelas de manutenção.
- [ ] Documentar política de updates.
