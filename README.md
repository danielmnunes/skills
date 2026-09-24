# remnote-skills

[![skills.sh](https://skills.sh/b/danielmnunes/remnote-skills)](https://skills.sh/danielmnunes/remnote-skills)
[![CI](https://github.com/danielmnunes/remnote-skills/actions/workflows/ci.yml/badge.svg)](https://github.com/danielmnunes/remnote-skills/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

Agent skills for studying with [RemNote](https://www.remnote.com): design flashcards, review a deck, model a topic with the Concept/Descriptor Framework, and serialize the result as text RemNote can paste or import.

The skills follow RemNote's own card types and import triggers. They keep the user's language and the source's uncertainty, and they do not write into a knowledge base unless a connected tool and a destination are both explicit.

## Install

```bash
npx skills add danielmnunes/remnote-skills
```

That installs the collection for the agents detected on your machine (Cursor, Claude Code, Codex, Gemini CLI, and others supported by the [skills CLI](https://github.com/vercel-labs/skills)).

Install one skill:

```bash
npx skills add danielmnunes/remnote-skills --skill remnote-text-import
```

## Try it

After installing, ask your agent things like:

- "Turn this textbook section into RemNote flashcards I can paste."
- "Model cellular respiration with Concepts and Descriptors, then give me the import text."
- "Review this deck: the Clozes give away the answer and two cards say the same thing."
- "Format these questions as a RemNote list card and a multiple-choice card."

## Skills

| Skill | Use it when |
| --- | --- |
| [remnote-flashcard-designer](skills/remnote-flashcard-designer/SKILL.md) | Choosing card types and writing recall prompts from source material. |
| [remnote-flashcard-reviewer](skills/remnote-flashcard-reviewer/SKILL.md) | Checking a deck for ambiguous prompts, unsupported answers, weak hints, and duplicates. |
| [remnote-concept-descriptor](skills/remnote-concept-descriptor/SKILL.md) | Structuring a topic as Concepts, Descriptors, and references. |
| [remnote-text-import](skills/remnote-text-import/SKILL.md) | Producing the paste/import text, including bullets, Cloze hints, lists, and multiple choice. |

A typical pass is design or model, then review, then text import. `remnote-text-import` is the only skill that emits RemNote delimiters. The others describe the cards; they hand serialization to it.

## What you get

- Card-type choice for Basic, Cloze, Concept, Descriptor, multi-line, list, and multiple choice, including when not to use each one.
- A review pass aimed at what the learner sees, parent context included.
- Concept/Descriptor outlines that keep hierarchy for parts and references for links that cross branches.
- A delimiter reference checked against the [official import guide](https://help.remnote.com/en/articles/9252072-how-to-import-flashcards-from-text), including the Concept forward cells that disagree with the guide's colon rule.

## Requirements

No RemNote install is required to generate cards or paste text. Import by pasting into RemNote or by using RemNote's text import. These skills do not bundle an API client.

## Repository layout

```
.
├── skills/
│   ├── remnote-flashcard-designer/
│   ├── remnote-flashcard-reviewer/
│   ├── remnote-concept-descriptor/
│   └── remnote-text-import/
│       ├── references/import-syntax.md
│       └── examples.md
├── CHANGELOG.md
└── LICENSE
```

Each `SKILL.md` follows the [Agent Skills specification](https://agentskills.io/specification). The directory name matches the `name` in that file, which is what the skills CLI and [skills.sh](https://skills.sh/danielmnunes/remnote-skills) expect.

## License

[MIT](LICENSE)
