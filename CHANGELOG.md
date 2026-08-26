# Changelog

As alterações relevantes deste projeto são documentadas aqui. O formato segue [Keep a Changelog](https://keepachangelog.com/pt/1.1.0/) e a versão segue [Semantic Versioning](https://semver.org/lang/pt-BR/).

## [Unreleased]

### Planeado

- Recolher feedback sobre formatos adicionais de access log Nginx.
- Avaliar saída estruturada sem aumentar dependências.

## [0.1.0] - 2026-08-26

### Adicionado

- Seis scripts Bash para disco, backups, portas, Docker, logs Nginx e informação do sistema.
- Sete cheatsheets e quatro checklists operacionais em português.
- Demo local reproduzível com dados sintéticos.
- Testes de fumo e CI com `bash -n` e ShellCheck.
- Templates de issue, pull request, contribuição e segurança.

### Alterado

- README reorganizado como landing page com quick start, exemplos, casos de uso e matriz de segurança.
- Resumo Nginx robusto para logs vazios e sem pipelines frágeis com `head`.
- Limpeza Docker sem `eval` e com verificação de acesso ao daemon.
- Backup protegido contra destinos dentro da pasta de origem.

[Unreleased]: https://github.com/JMT0306/pt-sysadmin-toolkit/compare/v0.1.0...HEAD
[0.1.0]: https://github.com/JMT0306/pt-sysadmin-toolkit/releases/tag/v0.1.0
