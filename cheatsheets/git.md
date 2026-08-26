# Cheatsheet: Git

## Init

```bash
git init
git status
git add README.md
git commit -m "docs: add readme"
```

## Clone

```bash
git clone https://github.com/JMT0306/pt-sysadmin-toolkit.git
cd pt-sysadmin-toolkit
```

## Branch

```bash
git branch
git switch -c minha-branch
git switch main
git branch -d minha-branch
```

## Commit

```bash
git add ficheiro
git commit -m "feat: add script"
git commit --amend
```

## Push

```bash
git push -u origin minha-branch
git push
```

## Pull

```bash
git pull
git pull --rebase
```

## Merge

```bash
git switch main
git merge minha-branch
```

## Rebase básico

```bash
git switch minha-branch
git fetch origin
git rebase origin/main
```

Use rebase com cuidado em branches partilhadas.

## Stash

```bash
git stash
git stash list
git stash pop
```

## Tags

```bash
git tag v0.1.0
git push origin v0.1.0
git tag -a v0.1.0 -m "Versão inicial"
```
