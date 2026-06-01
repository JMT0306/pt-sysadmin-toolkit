# Cheatsheet: Docker

Comandos úteis para operação diária com Docker.

## Containers

```bash
docker ps                   # containers em execução
docker ps -a                # todos os containers
docker start nome           # iniciar
docker stop nome            # parar
docker rm nome              # remover container parado
```

## Imagens

```bash
docker images               # listar imagens
docker pull nginx:latest    # descarregar imagem
docker build -t app:local . # construir imagem
docker rmi imagem           # remover imagem não usada
```

## Volumes

```bash
docker volume ls            # listar volumes
docker volume inspect nome  # detalhes
docker volume rm nome       # remover volume não usado
```

> Aviso: volumes podem conter dados persistentes. Não remova sem confirmar backups.

## Networks

```bash
docker network ls
docker network inspect bridge
docker network create app-net
docker network rm app-net
```

## Logs

```bash
docker logs container
docker logs -f container
docker logs --tail 100 container
```

## Exec

```bash
docker exec -it container sh
docker exec -it container bash
docker exec container env
```

## Compose

```bash
docker compose up -d
docker compose ps
docker compose logs -f
docker compose down
```

## Limpeza segura

```bash
docker system df            # ver espaço usado
docker container prune      # remover containers parados
docker image prune          # remover imagens dangling
docker network prune        # remover networks não usadas
docker builder prune        # limpar cache de build
```

Use `./scripts/docker-cleanup.sh --dry-run` para ver a limpeza prevista neste toolkit.
