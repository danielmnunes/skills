---
name: d2-generate-diagram
description: >-
  Create, render, edit, and optimize declarative diagrams of any type (system architecture,
  microservices, cloud infrastructure, sequence flows, ERD, decision trees, state machines)
  using the D2 CLI. Use whenever the user asks to generate, update, or compile D2 diagrams,
  or when visualizing software architectures, messaging pipelines, or flows with D2.
license: MIT
compatibility: Requires the d2 CLI on PATH (https://d2lang.com). Works with any agent that supports the Agent Skills spec, including Cursor, Claude Code, Codex, and Gemini CLI.
metadata:
  author: danielmnunes
  version: "1.0.0"
---

# D2 Diagrams Skill (`d2-generate-diagram`)

Expert workflow and guidelines for designing, writing, and compiling professional, publication-quality diagrams using the **D2 CLI**.

---

## 1. Quick Start Workflow

When asked to generate or modify a diagram:

1. **Plan Diagram Structure**:
   - Determine components, boundaries (containers), connections, and flow direction.
   - For architecture with multiple systems, use `direction: right` globally and `direction: down` inside containers to avoid overly wide diagrams.
2. **Write `.d2` Source Code**:
   - Use semantic shapes (`queue`, `cylinder`, `rectangle`, `cloud`, `person`, `diamond`).
   - Define reusable styling classes (`classes: { ... }`) for consistency.
   - Avoid remote icon URLs (e.g. `https://icons.terrastruct.com/...`) which can return HTTP 403 or fail offline; prefer native shapes, emojis, and hex colors.
3. **Compile and Verify**:
   - Render to SVG (vector) and PNG (high-resolution):
     ```bash
     d2 -l tala -t 4 diagram.d2 diagram.svg
     d2 --scale 2 -l tala -t 4 diagram.d2 diagram.png
     ```
   - If `tala` is unavailable or for specific hierarchical trees, use `-l elk` or `-l dagre`.
4. **Inspect the Output**:
   - Use file viewer or inspection tools to verify that edges don't overlap awkwardly and the aspect ratio is balanced.

---

## 2. CLI Command Reference

The flags below are the same in bash, zsh, and PowerShell. `d2` must be on `PATH` ([install](https://d2lang.com/tour/install/)).

### Basic Compilation
```bash
# Vector SVG (recommended for web, docs, crisp scaling)
d2 -l tala -t 4 input.d2 output.svg

# High-resolution PNG (recommended for slide decks, embeds)
d2 --scale 2 -l tala -t 4 input.d2 output.png

# PDF export
d2 -l tala -t 4 input.d2 output.pdf
```

### Layout Engines (`-l`)
| Engine | Flag | Strengths & When to Use |
| :--- | :--- | :--- |
| **TALA** *(Recommended)* | `-l tala` | Best for complex microservices, multi-container architectures, and bi-directional edges (e.g., ACK/NACK). Produces the most balanced aspect ratios. |
| **ELK** | `-l elk` | Eclipse Layout Kernel. Great for strictly layered hierarchical graphs and algorithmic layouts. |
| **Dagre** | `-l dagre` | Fast, lightweight default directed graph layout. Best for simple linear flows and trees. |

### Theming (`-t` / `--dark-theme`)
- **Theme 4** (`Cool Classics`): Clean, professional blue/neutral palette.
- **Theme 3** (`Flagship Terrastruct`): Modern high-contrast corporate look.
- **Theme 0** (`Neutral Default`): Minimalist grayscale with subtle accents.
- **Theme 104** (`Everglade Green`): Ideal for Spring Boot and nature-themed components.
- **Theme 200** (`Dark Mauve`): Built-in dark mode (`d2 --dark-theme 200 ...`).

### Live Watch Mode
```bash
# Open browser and live-reload on save
d2 --watch --browser input.d2
```

### Sketch Mode (Hand-drawn / Whiteboard style)
```bash
d2 --sketch -l tala input.d2 sketch.svg
```

---

## 3. Critical Lessons & Pitfalls to Avoid

### ⚠️ Never Put Layout/Theme inside `vars.d2-config`
In D2 CLI v0.9+, setting `layout` or `theme` inside `d2-config` will fail with:
`err: "layout" is not a valid config`.
Always pass these via CLI arguments:
```bash
# CORRECT
d2 -l tala -t 4 diagram.d2 diagram.svg

# AVOID in .d2 file:
# vars: { d2-config: { layout: elk, theme: 4 } }
```

### 💡 Standalone Icons with `shape: image`
By default, when defining an `icon`, D2 renders it **inside a rectangular box** with borders and fill. To make the icon itself act as the standalone node (without an enclosing bounding box, placing the label below):

```d2
pubsub: "Cloud Pub/Sub" {
  shape: image
  icon: "https://icons.d2lang.com/gcp%2FProducts%20and%20services%2FData%20Analytics%2FCloud%20PubSub.svg"
  width: 80   # optional: customize dimensions
  height: 80
}
```

### ⚠️ External Icons: `icons.d2lang.com` vs. Native Shapes
The official D2 icons repository is hosted at `https://icons.d2lang.com/`. Keep in mind two critical caveats when using external icons:

1. **HTTP 403 Forbidden Error (Amazon S3 / CloudFront)**:
   - The `icons.d2lang.com` repository is stored in an Amazon S3 bucket with private `ListBucket` permissions.
   - **Whenever a path does not exist, has typos, incorrect casing, or lacks URL-encoding (`%2F` for `/`, `%20` for space)**, S3 returns **`403 Forbidden`** (AccessDenied) instead of `404 Not Found`.
   - Legacy domains like `icons.terrastruct.com` are deprecated and return 403.
   - **Correct Format**: `https://icons.d2lang.com/<FOLDER>%2F<SUBFOLDER>%2F<NAME>.svg`
   - *Working Example*: `https://icons.d2lang.com/gcp%2FProducts%20and%20services%2FData%20Analytics%2FCloud%20PubSub.svg`

2. **Parser Incompatibility When Exporting to PNG (`d2svgimport`)**:
   - For **SVG** exports, D2 embeds the SVG asset directly and compiles successfully (even with `shape: image`).
   - However, for **PNG / PDF** exports, D2 runs its internal rasterizer parser `d2svgimport`.
   - Certain vendor SVGs (such as some official GCP icons exported from Illustrator) contain advanced CSS properties (e.g. `style="isolation: isolate;"`), causing PNG generation to fail with:
     `d2svgimport: element <path> has unsupported style property "isolation"`.
   - Clean SVGs (e.g. `dev%2Fpostgresql.svg`, `dev%2Fjava.svg`) work flawlessly in both SVG and PNG.

**Golden Rules**:
- When generating **SVG only**, or when icons are tested and clean: use `shape: image` with `https://icons.d2lang.com/<encoded-path>.svg` or trusted CDNs.
- To guarantee universal compatibility and immediate **PNG/PDF** exports: combine native semantic shapes (`shape: queue`, `cylinder`, `person`) with brand hex colors and `classes`.

### ⚠️ The "Infinite Width" Anti-Pattern
When `direction: right` is set at root, nested containers inherit it by default, causing all sub-nodes to align horizontally. A 3-tier architecture can easily become 5,000+ pixels wide.
- **Fix**: Set `direction: down` inside sub-containers:
  ```d2
  direction: right

  app1: "Service A" {
    direction: down
    controller -> service -> repository
  }

  cloud: "Cloud Provider" {
    direction: down
    topic -> subscription
  }

  app2: "Service B" {
    direction: down
    listener -> handler -> db
  }

  app1 -> cloud.topic
  cloud.subscription -> app2.listener
  ```

---

## 4. Reusable Style Classes Template

Always define clean classes to maintain consistent color semantics across diagrams:

```d2
classes: {
  spring_service: {
    style: {
      fill: "#f1f8e9"
      stroke: "#2e7d32"
      stroke-width: 2
      border-radius: 10
      font-color: "#1b5e20"
      shadow: true
    }
  }
  cloud_container: {
    style: {
      fill: "#e8f0fe"
      stroke: "#1a73e8"
      stroke-width: 2
      border-radius: 12
      font-color: "#174ea6"
      shadow: true
    }
  }
  queue_node: {
    shape: queue
    style: {
      fill: "#1a73e8"
      stroke: "#1557b0"
      stroke-width: 2
      font-color: "#ffffff"
      shadow: true
    }
  }
  database_node: {
    shape: cylinder
    style: {
      fill: "#ffffff"
      stroke: "#5f6368"
      border-radius: 6
    }
  }
  failure_node: {
    shape: queue
    style: {
      fill: "#ea4335"
      stroke: "#c5221f"
      stroke-width: 2
      font-color: "#ffffff"
    }
  }
}
```

---

## 5. Diagram Types & Templates

See reference files and examples in:
- [CLI and Layouts Reference](./references/cli-and-layouts.md)
- [Microservices & Pub/Sub Architecture](./examples/microservices-pubsub.d2)
- [Sequence / Request Flow](./examples/sequence-flow.d2)
- [Relational Database ERD](./examples/database-erd.d2)
- [Workflow / Decision Tree](./examples/decision-tree.d2)
