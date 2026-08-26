# Plano de lançamento orgânico

## Goal

Apresentar o `pt-sysadmin-toolkit` a pessoas que mantêm Linux em português, recolher problemas reais e transformar esse feedback em pequenas melhorias. O objetivo não é pedir estrelas; é provar utilidade.

## Before launch

- Confirmar CI verde na `main` e publicar `v0.1.0` com as notas preparadas.
- Executar o quick start numa instalação Debian/Ubuntu limpa.
- Gravar o GIF com `demo/demo.tape`, verificar que todo o output é sintético e colocá-lo abaixo da introdução do README.
- Configurar descrição, topics e social preview conforme `docs/GITHUB_SETUP.md`.
- Ativar Issues, Discussions e private vulnerability reporting.
- Criar 3–5 issues pequenas e honestas a partir da roadmap, incluindo fixtures de Nginx, documentação de outra distro e tradução PT-BR. Marcar `good first issue` apenas quando o escopo e os critérios de aceitação estiverem completos.
- Preparar uma resposta curta para perguntas de segurança: o que é read-only, o que cria ficheiros e o que remove recursos.

## Launch

Mensagem base: “Ao manter pequenas VPS, estava sempre a procurar os mesmos comandos. Organizei os scripts e checklists que uso num toolkit em português, com dry-run, CI e uma demo reproduzível.”

### Canais e adaptação

- **LinkedIn:** contar o problema operacional e mostrar um clip de 15–25 segundos. Explicar uma decisão de segurança, não listar todos os ficheiros.
- **DEV Community ou Hashnode:** publicar um tutorial completo “Diagnóstico inicial de uma VPS Linux em 10 minutos”, usando o projeto como material de apoio.
- **Comunidades portuguesas de programação/Linux:** pedir feedback sobre terminologia, distribuições e lacunas reais. Respeitar regras de autopromoção.
- **Reddit:** usar apenas comunidades onde a partilha de projetos seja permitida e adaptar o texto à discussão técnica. `r/linuxadmin`, `r/selfhosted` ou `r/homelab` exigem conteúdo útil em inglês; só publicar quando houver documentação inglesa suficiente ou uma pergunta concreta relevante.
- **Show HN:** não é prioridade para a primeira versão. Considerar apenas depois de existir uma capacidade distintiva e demo que interesse além do público lusófono.

Não publicar a mesma mensagem no mesmo dia em todos os canais. Espaçar partilhas, responder à conversa de cada comunidade e não enviar mensagens privadas não solicitadas.

## After launch

### Primeiras 48 horas

- Responder a bugs com reprodução, impacto e workaround quando existir.
- Agradecer sugestões sem prometer que todas entram na roadmap.
- Transformar feedback repetido em issues pequenas com critérios de aceitação.
- Corrigir rapidamente instruções quebradas; evitar adicionar scripts grandes por impulso.

### Primeiras quatro semanas

- Publicar releases patch para correções e uma minor apenas quando houver valor coerente.
- Escrever um post técnico por problema resolvido: parsing seguro de logs, desenho de dry-run ou teste de scripts Bash.
- Rever semanalmente issues sem resposta, links, compatibilidade e exemplos.
- Convidar um contribuidor apenas de forma contextual: “esta issue tem escopo e testes; quer continuar a proposta num PR?”.
- Medir sinais de utilidade que orientem produto: clones, issues reproduzíveis, utilizadores que completam o quick start e contribuições. Não transformar estes sinais em alegações de adoção.

## Success criteria

- Pelo menos duas pessoas externas conseguem executar a demo sem ajuda.
- Feedback produz melhorias verificáveis no README ou nos scripts.
- Issues recebem resposta clara e os limites de segurança permanecem explícitos.
- O projeto mantém um ritmo sustentável, sem spam, engagement artificial ou promessas não demonstradas.
