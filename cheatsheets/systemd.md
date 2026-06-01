# Cheatsheet: systemd

## Status

```bash
systemctl status nginx
systemctl is-active nginx
systemctl is-enabled nginx
```

## Start

```bash
sudo systemctl start nginx
```

## Stop

```bash
sudo systemctl stop nginx
```

## Restart

```bash
sudo systemctl restart nginx
sudo systemctl reload nginx
```

## Enable

```bash
sudo systemctl enable nginx
sudo systemctl enable --now nginx
```

## Disable

```bash
sudo systemctl disable nginx
sudo systemctl disable --now nginx
```

## Logs com journalctl

```bash
journalctl -u nginx
journalctl -u nginx -f
journalctl -u nginx --since "1 hour ago"
journalctl -xe
```

## Criar serviço simples

Ficheiro `/etc/systemd/system/exemplo.service`:

```ini
[Unit]
Description=Serviço de exemplo
After=network.target

[Service]
Type=simple
ExecStart=/usr/local/bin/exemplo.sh
Restart=on-failure

[Install]
WantedBy=multi-user.target
```

Ativar:

```bash
sudo systemctl daemon-reload
sudo systemctl enable --now exemplo.service
```
