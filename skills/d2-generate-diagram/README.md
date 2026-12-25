# d2-generate-diagram

[![skills.sh](https://skills.sh/b/danielmnunes/d2-generate-diagram)](https://skills.sh/danielmnunes/d2-generate-diagram)
[![CI](https://github.com/danielmnunes/d2-generate-diagram/actions/workflows/ci.yml/badge.svg)](https://github.com/danielmnunes/d2-generate-diagram/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

Agent skill for designing and compiling publication-quality [D2](https://d2lang.com) diagrams: system architecture, microservices, sequence flows, ERDs, decision trees, and state machines.

The skill teaches an agent the D2 CLI, layout engines, themes, and the failure modes that waste a compile — invalid `d2-config`, remote icons that return HTTP 403, SVGs that break PNG export, and nested containers that stretch a diagram to thousands of pixels wide.

## Install

```bash
npx skills add danielmnunes/d2-generate-diagram
```

That installs the skill for the agents detected on your machine (Cursor, Claude Code, Codex, Gemini CLI, and others supported by the [skills CLI](https://github.com/vercel-labs/skills)).

Install only this skill from a clone:

```bash
npx skills add danielmnunes/d2-generate-diagram --skill d2-generate-diagram
```

## Try it

After installing, ask your agent things like:

- "Draw an event-driven checkout architecture with Pub/Sub, a dead-letter queue, and PostgreSQL. Compile it to SVG and PNG."
- "Turn this API flow into a D2 sequence diagram and fix any overlapping edges."
- "Model these tables as a D2 ERD with primary and foreign keys."
- "Make a decision tree for our CI pipeline: build, tests, quality gate, staging."

## What you get

- A default compile command: `d2 -l tala -t 4 diagram.d2 diagram.svg` (and a 2× PNG).
- Layout choice: TALA for architectures, ELK for strict hierarchies, Dagre for small flows.
- Reusable style classes and semantic shapes (`queue`, `cylinder`, `person`, `diamond`, `sql_table`).
- Worked sources in [`examples/`](examples/) for architecture, sequence, ERD, and decision flows.
- A longer flag and troubleshooting guide in [`references/cli-and-layouts.md`](references/cli-and-layouts.md).

## Requirements

The [D2 CLI](https://d2lang.com/tour/install/) (`d2`) must be on `PATH`. The skill does not bundle the compiler.

```bash
curl -fsSL https://d2lang.com/install.sh | sh -s --
d2 version
```

## Examples

Sources live in [`examples/`](examples/). Previews below were rendered with `d2 -l tala -t 4`.

### Event-driven microservices

[`examples/microservices-pubsub.d2`](examples/microservices-pubsub.d2)

<img src="assets/previews/microservices-pubsub.png" alt="Event-driven microservices with Cloud Pub/Sub, a dead-letter queue, and PostgreSQL" width="920">

### Sequence flow

[`examples/sequence-flow.d2`](examples/sequence-flow.d2)

<img src="assets/previews/sequence-flow.png" alt="Authentication sequence from browser through API gateway, auth service, and Redis" width="640">

### Entity relationship diagram

[`examples/database-erd.d2`](examples/database-erd.d2)

<img src="assets/previews/database-erd.png" alt="E-commerce ERD with users, orders, order items, and products" width="920">

### Decision tree

[`examples/decision-tree.d2`](examples/decision-tree.d2)

<img src="assets/previews/decision-tree.png" alt="CI/CD decision flowchart from pull request to staging" width="640">

Regenerate the previews after editing an example:

```bash
bash scripts/render-examples.sh
```

## Repository layout

```
.
├── SKILL.md                         # instructions the agent loads
├── references/cli-and-layouts.md    # flags, engines, icons, errors
├── examples/                        # .d2 sources
├── assets/previews/                 # rendered SVG and PNG
└── scripts/render-examples.sh       # compile every example
```

`SKILL.md` follows the [Agent Skills specification](https://agentskills.io/specification). The directory name matches the skill name (`d2-generate-diagram`), which is what the skills CLI and [skills.sh](https://skills.sh/danielmnunes/d2-generate-diagram/d2-generate-diagram) expect.

## License

[MIT](LICENSE)
