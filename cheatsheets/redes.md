# Cheatsheet: redes

## ip

```bash
ip address
ip -brief address
ip route
ip link show
```

## ping

```bash
ping 8.8.8.8
ping exemplo.com
ping -c 4 1.1.1.1
```

## traceroute

```bash
traceroute exemplo.com
tracepath exemplo.com      # alternativa comum em alguns sistemas
```

## ss

```bash
ss -tulpen                 # portas TCP/UDP abertas
ss -tnp                    # ligações TCP
ss -tulpn | grep :80
```

## dig

```bash
dig exemplo.com
dig exemplo.com A
dig exemplo.com MX
dig @1.1.1.1 exemplo.com
```

## nslookup

```bash
nslookup exemplo.com
nslookup exemplo.com 8.8.8.8
```

## curl

```bash
curl -I https://exemplo.com
curl -v http://127.0.0.1:8080
curl --connect-timeout 5 https://exemplo.com
```

## Portas

```bash
ss -tulpen
sudo lsof -i :80           # se lsof estiver instalado
nc -vz host 443            # se netcat estiver instalado
```

## DNS

```bash
cat /etc/resolv.conf
resolvectl status          # em sistemas com systemd-resolved
```

## Gateway

```bash
ip route | grep default
ping -c 4 $(ip route | awk '/default/ {print $3; exit}')
```
