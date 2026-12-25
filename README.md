# skills

[![skills.sh](https://skills.sh/b/danielmnunes/skills)](https://skills.sh/danielmnunes/skills)
[![CI](https://github.com/danielmnunes/skills/actions/workflows/ci.yml/badge.svg)](https://github.com/danielmnunes/skills/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

Minhas [Agent Skills](https://agentskills.io/specification), instaláveis pelo [skills CLI](https://github.com/vercel-labs/skills).

## Instalação

Todas (o CLI pergunta quais):

```bash
npx skills add danielmnunes/skills
```

Uma só:

```bash
npx skills add danielmnunes/skills --skill strava
```

## Skills

| Skill | O que faz | Requisitos |
| --- | --- | --- |
| [d2-generate-diagram](skills/d2-generate-diagram/) ([exemplos](docs/d2-generate-diagram/README.md)) | Cria e compila diagramas D2 (arquitetura, sequência, ERD, decisão) | [CLI `d2`](https://d2lang.com/tour/install/) |
| [remnote-concept-descriptor](skills/remnote-concept-descriptor/) | Estrutura um tema em Concepts e Descriptors | nenhum |
| [remnote-flashcard-designer](skills/remnote-flashcard-designer/) | Cria flashcards para o RemNote | nenhum |
| [remnote-flashcard-reviewer](skills/remnote-flashcard-reviewer/) | Revisa cards e decks | nenhum |
| [remnote-text-import](skills/remnote-text-import/) | Gera o texto para colar ou importar no RemNote | nenhum |
| [strava](skills/strava/) | Consulta seus dados do Strava, somente leitura | Python 3 e um app na API do Strava ([setup](skills/strava/references/setup.md)) |

## Licença

[MIT](LICENSE)
