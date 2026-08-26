# Demo reproduzível

[`demo.sh`](demo.sh) cria dados sintéticos numa pasta temporária e demonstra três operações reais do toolkit:

1. resumo de um access log Nginx;
2. pré-visualização da limpeza Docker em `--dry-run`;
3. criação de um backup `.tar.gz`.

O script não precisa de `sudo`, não contacta serviços externos e remove os dados temporários ao terminar.

## Executar localmente

```bash
chmod +x demo/demo.sh
./demo/demo.sh
```

## Gravar com VHS

Instale o [VHS](https://github.com/charmbracelet/vhs), execute a partir da raiz do repositório e reveja o GIF antes de o publicar:

```bash
vhs demo/demo.tape
```

O ficheiro gerado fica em `assets/pt-sysadmin-toolkit-demo.gif`. O `.gitignore` evita que seja publicado sem revisão explícita.

Para uma gravação com asciinema, use `asciinema rec assets/pt-sysadmin-toolkit-demo.cast` e execute `./demo/demo.sh` dentro da sessão.
