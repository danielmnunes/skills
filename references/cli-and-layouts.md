# D2 CLI & Layout Engines Reference Guide

Detailed reference for flags, engines, themes, and troubleshooting when compiling D2 diagrams.

---

## 1. D2 CLI Flags Cheat Sheet

| Flag | Full Form | Description | Recommended Value |
| :--- | :--- | :--- | :--- |
| `-l` | `--layout` | Specifies layout engine (`tala`, `elk`, `dagre`) | `tala` for architectures, `elk` for trees |
| `-t` | `--theme` | Light/base theme ID (0-303) | `4` (Cool Classics) or `3` (Flagship) |
| | `--dark-theme` | Theme ID used when viewer browser is in dark mode | `200` (Dark Mauve) |
| | `--scale` | Multiplier for raster exports (PNG/GIF) | `2` (Crisp 2x resolution) |
| `-s` | `--sketch` | Enables hand-drawn sketchy style | Use for informal architecture reviews |
| `-w` | `--watch` | Watches file changes and reloads | Pair with `--browser` |
| | `--browser` | Auto-opens browser window on watch mode | `--browser` |
| `-c` | `--center` | Centers the SVG in the viewport | `true` for presentations |
| | `--pad` | Padding in pixels around the diagram (default: 100) | `50` or `80` |

---

## 2. Choosing the Right Layout Engine

### `tala` (Native D2 Engine)
- **Strengths**: Best-in-class edge routing, avoidance of overlapping lines, intelligent handling of bi-directional arrows (e.g. Request + Response, Publish + ACK/NACK).
- **Ideal For**: Microservices architecture, cloud topology, distributed systems, event-driven pipelines.
- **Syntax Note**: Supports nested subgraphs with internal `direction: down` within a root `direction: right`.

### `elk` (Eclipse Layout Kernel)
- **Strengths**: Strict algorithmic layered layout, mathematical consistency.
- **Ideal For**: Flowcharts, state charts, nested component hierarchies.
- **Consideration**: Inherits outer direction strictly across nested nodes unless manually styled.

### `dagre` (Bundled Dagre Engine)
- **Strengths**: Fast, lightweight, zero overhead.
- **Ideal For**: Linear pipelines, CI/CD workflows, small diagrams (< 10 nodes).
- **Consideration**: Reverse edges (arrows pointing backwards) can push downstream nodes into unwanted corners.

---

## 3. Tested Alternative Icon Sources (Direct CDNs for D2)

In addition to the official repository (`icons.d2lang.com`), D2 supports any direct public SVG URL via CDN or local filesystem paths (`./icon.svg`). The 5 best tested and verified universal sources:

| Source | Specialty | D2 URL Pattern | Working Example |
| :--- | :--- | :--- | :--- |
| **1. Devicon** | Programming languages, frameworks, databases, and dev tools | `https://cdn.jsdelivr.net/gh/devicons/devicon@latest/icons/<name>/<name>-original.svg` | `https://cdn.jsdelivr.net/gh/devicons/devicon@latest/icons/spring/spring-original.svg` |
| **2. Simple Icons** | 3,000+ technology and brand logos (GCP, AWS, Kafka) | `https://cdn.jsdelivr.net/npm/simple-icons@latest/icons/<name>.svg` | `https://cdn.jsdelivr.net/npm/simple-icons@latest/icons/googlecloud.svg` |
| **3. Iconify** | Meta-repository with 200,000+ icons (MDI, Logos, Carbon) | `https://api.iconify.design/<pack>/<name>.svg?width=128&height=128` | `https://api.iconify.design/logos/kafka-icon.svg?width=128&height=128` |
| **4. Svgl** | Modern and clean logos for dev libraries and cloud providers | `https://svgl.app/library/<name>.svg` | `https://svgl.app/library/docker.svg` |
| **5. Lucide Icons** | Clean vector stroke icons for infrastructure, servers, network, and UI | `https://unpkg.com/lucide-static@latest/icons/<name>.svg` | `https://unpkg.com/lucide-static@latest/icons/server.svg` |

> [!TIP]
> **Tip for Iconify with PNG**: Append `?width=128&height=128` to the Iconify API URL so the D2 rasterizer (`d2svgimport`) does not reject relative `1em` units.


## Semantic shapes

| Target Concept | D2 Shape Syntax | Visual Appearance |
| :--- | :--- | :--- |
| API / Service / App | `shape: rectangle` (default) | Box with optional `border-radius: 8` |
| Queue / Topic / Kafka / PubSub | `shape: queue` | Cylinder on its side (conveyor/pipe) |
| Database / Cache / Storage | `shape: cylinder` | Upright disk/can |
| Cloud Boundary | Container with `style.border-radius: 14` | Rounded boundary box |
| User / Actor / Client | `shape: person` | Silhouette figure |
| Decision / Gateway / Router | `shape: diamond` | Diamond |
| Document / File / Schema | `shape: document` | Document with folded edge |
| Process Step / Phase | `shape: step` | Chevron |

---

## 4. Connection Styles

```d2
# Standard solid arrow
serviceA -> serviceB: "RPC / Synchronous"

# Asynchronous / Event / Streaming (dashed + animated)
topic -> subscriber: "Event Stream" {
  style: {
    stroke-dash: 4
    animated: true
  }
}

# Bidirectional
client <-> server: "WebSocket / Duplex"

# Acknowledgment / Return flow (colored dashed)
subscriber -> topic: "ACK / Commit" {
  style: {
    stroke: green
    stroke-dash: 3
  }
}

# Failure / Error path (red dashed)
worker -> dead_letter: "Max Retries Exceeded" {
  style: {
    stroke: red
    stroke-dash: 4
  }
}
```

---

## 5. Troubleshooting Common D2 CLI Errors

1. **`err: "layout" is not a valid config`**:
   - Cause: Attempting to specify `d2-config { layout: ... }` inside `.d2`.
   - Fix: Specify `-l <engine>` in the CLI command.

2. **`err: failed to bundle remote images: 403 Forbidden` / Icon Errors**:
   - **S3 Behavior**: The `icons.d2lang.com` CDN runs on Amazon S3 with private listing permissions (`s3:ListBucket` disabled). If the URL contains any typo, incorrect casing, or unencoded slashes (`/` instead of `%2F`), S3 returns **403 Forbidden** (rather than 404).
   - **Correct Format**: Use the gallery convention `https://icons.d2lang.com/<url_encoded_path>.svg`.
     Example: `https://icons.d2lang.com/gcp%2FProducts%20and%20services%2FData%20Analytics%2FCloud%20PubSub.svg`.
   - **PNG Rasterization Failure (`d2svgimport: element <path> has unsupported style property "isolation"`)**:
     Compiling to SVG works 100%. However, when rendering to **PNG**, D2's internal rasterizer parser (`d2svgimport`) rejects CSS properties such as `isolation: isolate`. For total PNG compatibility, use native shapes (`shape: queue`) or icons without complex CSS (such as `dev%2Fpostgresql.svg` or `dev%2Fjava.svg`).

3. **Diagram is extremely wide (several thousand pixels)**:
   - Cause: `direction: right` applied to outer diagram and all nested containers.
   - Fix: Add `direction: down` inside internal containers (e.g. inside `app_producer { direction: down ... }`).
