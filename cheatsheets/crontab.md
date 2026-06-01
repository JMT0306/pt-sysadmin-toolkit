# Cheatsheet: crontab

## Sintaxe

```text
* * * * * comando
│ │ │ │ │
│ │ │ │ └── dia da semana (0-7, domingo é 0 ou 7)
│ │ │ └──── mês (1-12)
│ │ └────── dia do mês (1-31)
│ └──────── hora (0-23)
└────────── minuto (0-59)
```

## Exemplos comuns

```cron
# Todos os dias às 02:30
30 2 * * * /usr/local/bin/backup.sh

# A cada 15 minutos
*/15 * * * * /usr/local/bin/check.sh

# Segunda-feira às 08:00
0 8 * * 1 /usr/local/bin/relatorio.sh
```

## Logs

Em Debian/Ubuntu, eventos do cron aparecem frequentemente em:

```bash
grep CRON /var/log/syslog
journalctl -u cron
```

## Boas práticas

- Use caminhos absolutos nos comandos.
- Redirecione saída para logs.
- Teste o comando manualmente antes de colocar no cron.
- Evite tarefas pesadas ao mesmo minuto em vários servidores.
- Documente o objetivo da tarefa com comentários.

Exemplo com log:

```cron
0 3 * * * /usr/local/bin/backup.sh >> /var/log/backup.log 2>&1
```

## Erros frequentes

- PATH diferente do terminal interativo.
- Permissões insuficientes no script.
- Script sem bit de execução.
- Comando depende de variáveis de ambiente não definidas.
- Falta de redirecionamento de logs dificulta diagnóstico.
