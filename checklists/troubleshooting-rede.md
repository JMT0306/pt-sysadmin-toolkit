# Checklist: troubleshooting de rede

Use esta lista para diagnosticar problemas de conectividade de forma ordenada.

## IP local

- [ ] Confirmar IP com `ip -brief address`.
- [ ] Confirmar interface ativa com `ip link show`.
- [ ] Verificar se o IP está na rede esperada.

## Gateway

- [ ] Ver rota default com `ip route`.
- [ ] Fazer ping ao gateway.
- [ ] Confirmar gateway configurado no painel da cloud ou router.

## DNS

- [ ] Testar IP externo com `ping -c 4 1.1.1.1`.
- [ ] Testar nome com `ping -c 4 exemplo.com`.
- [ ] Consultar DNS com `dig exemplo.com` ou `nslookup exemplo.com`.
- [ ] Ver `/etc/resolv.conf` ou `resolvectl status`.

## Portas

- [ ] Confirmar serviço local com `ss -tulpen`.
- [ ] Confirmar porta correta no serviço.
- [ ] Testar com `curl -v http://127.0.0.1:PORTA` quando for HTTP.

## Firewall

- [ ] Rever UFW com `sudo ufw status verbose`.
- [ ] Rever regras de cloud firewall/security group.
- [ ] Confirmar que a porta está permitida na origem correta.

## Rota

- [ ] Testar rota com `traceroute` ou `tracepath`.
- [ ] Confirmar se o problema é local, ISP, cloud ou destino.

## Serviço local

- [ ] Ver status com `systemctl status SERVICO`.
- [ ] Ver logs com `journalctl -u SERVICO -f`.
- [ ] Confirmar que o serviço escuta em `0.0.0.0` ou IP correto quando precisa de acesso externo.

## Logs

- [ ] Ver logs da aplicação.
- [ ] Ver logs do reverse proxy, se existir.
- [ ] Ver logs de firewall, se configurados.

## Conectividade externa

- [ ] Testar a partir de outra rede.
- [ ] Testar com IPv4 e IPv6, se aplicável.
- [ ] Confirmar DNS público atualizado.
