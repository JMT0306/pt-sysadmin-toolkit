# Auditoria do perfil GitHub

Auditoria dos 13 repositórios públicos de [`JMT0306`](https://github.com/JMT0306), realizada em 26 de agosto de 2026 com base nos metadados e no conteúdo das branches predefinidas. Não foram alterados, eliminados, arquivados ou tornados privados outros repositórios.

## Prioridade recomendada

| Prioridade | Repositório | Avaliação | Próxima decisão |
| --- | --- | --- | --- |
| 1 | `pt-sysadmin-toolkit` | Melhor combinação atual de utilidade, foco, documentação, segurança e potencial de contribuição | Flagship; fixar no perfil e manter releases pequenas |
| 2 | `ASTROAZOR` | Ideia original e didática, dois notebooks e boa narrativa no README interno | Mover o projeto da subpasta para a raiz, alinhar caminhos, adicionar licença e completar o percurso mínimo antes de fixar |
| 3 | `AI_OCR_SOL` | Resolve um problema real de OCR documental e tem implementação substancial | Escolher um único fluxo, remover caminhos Windows pessoais, criar `requirements.txt`, CLI, fixtures anónimas e testes |
| 4 | `IA_TEXTRESUMES_TOPICDETECTION` | Demo Streamlit com caso de uso compreensível | Rever autoria/licenças, remover `__pycache__` e dados NLTK duplicados, melhorar instalação e documentar limitações dos resultados |
| 5 | `PCO_Projeto_Grupo09` | Projeto Java com estrutura MVC, mas sem README e com artefactos compilados versionados | Documentar como projeto académico, corrigir layout Maven, remover `target/` e tratar passwords de forma adequada a uma demo |
| 6 | `Sistema-Gestao-Voos-Aeroporto` | Código Java pequeno, sem build reproduzível, testes, licença ou README | Documentar ou tornar privado após rever o valor público |
| 7 | `SD_GAME_v0.1` | Versão mais completa do jogo distribuído | Consolidar aqui o histórico útil, remover `__pycache__`/logs e documentar cliente, servidor e protocolo |
| 8 | `website` | Site estático antigo sem documentação e com pouco valor como ferramenta reutilizável | Arquivar ou tornar privado depois de confirmar que não é usado como site ativo |

## Repositórios que prejudicam a primeira impressão

- `SD_GAME_V0.0`, `SD_GAME_V0.01`, `SD_GAME_v0.02` e `SD_GAME_v0.1` parecem snapshots do mesmo projeto. Consolidar conteúdo útil em `SD_GAME_v0.1` e, depois de preservar o histórico necessário, arquivar as versões antigas.
- `GALAXYAZOR`, `DAI` e `SD_GAME_v0.02` estão vazios. Recomenda-se arquivar ou tornar privados quando não servirem de placeholder intencional.
- `PCO_Projeto_Grupo09` inclui ficheiros `.class`/`target`; os projetos Python de jogo incluem `__pycache__`; `IA_TEXTRESUMES_TOPICDETECTION` inclui dependências NLTK volumosas e duplicadas. Estes artefactos fazem os repositórios parecerem exports locais em vez de projetos mantidos.
- Vários repositórios não têm README, descrição, licença, instruções de instalação ou testes. Não devem ser fixados no perfil no estado atual.

## Showcase recomendado

Fixar já apenas `pt-sysadmin-toolkit`. Preparar `ASTROAZOR` como segundo flagship educativo e `AI_OCR_SOL` como terceiro flagship aplicado. Esta combinação mostrará operações Linux/Bash, ciência de dados/notebooks e Python/OCR sem polir superficialmente todos os projetos.

## Riscos e oportunidades principais

- O `AI_OCR_SOL` contém caminhos locais como `C:\Users\joaoterra\...` e `C:\poppler\...`, além de pressupostos específicos sobre ficheiros de compras. Parametrização e exemplos sintéticos são pré-requisitos para uso externo.
- `IA_TEXTRESUMES_TOPICDETECTION` declara basear-se noutro repositório, mas não tem licença própria nem uma separação clara entre código adaptado e original. Esclarecer proveniência antes de o promover.
- `ASTROAZOR` anuncia notebooks ainda não presentes e o README útil está numa subpasta. Um percurso curto com 2–3 notebooks completos e verificáveis terá maior impacto do que uma roadmap extensa.
- Os quatro repositórios de jogo devem tornar-se um único histórico coerente, não quatro resultados de pesquisa concorrentes.
