# RemNote text import syntax

Use only the entries needed for the requested output. These are **text paste/import** triggers from the [official import guide](https://help.remnote.com/en/articles/9252072-how-to-import-flashcards-from-text). They are not a general API schema, and they are not identical to every delimiter used while typing inside the editor.

Typing in the editor is documented separately in [Creating Flashcards](https://help.remnote.com/en/articles/6025481-creating-flashcards). One known difference: the editor article describes a bidirectional Descriptor as `;<>`, while the import table's two-way Descriptor cell is `;;<`. For paste or import, follow this file.

## Basic cards

| Card | Text to import | Note |
| --- | --- | --- |
| Forward | `Question >> Answer` | `==` is also supported. |
| Backward | `Answer << Question` | Confirm the desired recall direction. |
| Two way | `Term <> Definition` | Both directions should make sense. |
| Disabled | `Question >- Answer` | The card is created but not queued. |

## Cloze

| Card | Text to import | Note |
| --- | --- | --- |
| Cloze | `The {{mitochondrion}} produces ATP.` | Each pasted Cloze in a bullet is independent. Clozes cannot be merged before paste. |
| Cloze with hint | `The {{mitochondrion}}{({organelle})} produces ATP.` | The hint is `{({...})}`. It should clarify without giving away the answer. |

## Bullets and nesting

A leading `-` is optional. RemNote turns dashes into bullets on paste. Nesting comes from leading spaces. The exact count does not matter if each level is consistent. Pick one style and keep it.

```text
- Cell :: Basic unit of life
  - main function ;; Carries out life processes
  - What surrounds a cell? >> Plasma membrane
```

## Multi-line, list, and multiple choice

`>>>` marks the front of a multi-line card. Indented children are the card items, revealed together. `<<<` is the backward multi-line form, and `<><` is the two-way form.

`>>1.` marks a list-answer card. Children are numbered from their order in the import and tested one at a time. Also: `<<1.` backward, `<>1.` two-way, `>-1.` disabled. Do not number a set of answers unless order is part of the learning goal.

`>>A)` marks multiple choice. Indented children are the options. The first imported option is marked correct, even though RemNote shuffles options during review. Extra detail about an option can sit in a bullet nested under that option; it is shown after the answer. `>-A)` creates a disabled multiple-choice card.

```text
- Name the stages of mitosis in order >>1.
  - Prophase
  - Metaphase
  - Anaphase
  - Telophase
- Which organelle produces most of a cell's ATP? >>A)
  - Mitochondrion
  - Nucleus
  - Ribosome
```

## Extra Card Detail

Add the power-up by writing `#[[Extra Card Detail]]` on the bullet that should hold the extra detail.

## Concept and Descriptor cards

Concept delimiters start with `:`. Descriptor delimiters start with `;`. Indent a Descriptor under the Concept it describes.

| | Forward | Backward | Two way | Disabled |
| --- | --- | --- | --- | --- |
| Concept | `:>` | `:<` | `::` | `:-` |
| Descriptor | `;;` | `;<` | `;;<` | `;-` |

Example: `Mitochondrion :: Organelle that produces ATP`

### Multi-line, list, and multiple choice

The import guide publishes these cells. Several Concept forward cells start with `;` (`;>>`, `;>>1.`, `;>>A)`) even though the same page says Concept delimiters start with `:`, and the matching backward cells start with `:`. Copy the published cell when that variant is required, and tell the user the guide is inconsistent there. Do not invent a colon spelling such as `:>>`.

| | Forward | Backward | Two way | Disabled |
| --- | --- | --- | --- | --- |
| Concept multi-line | `;>>` | `:<<` | — | — |
| Descriptor multi-line | `;;>` | `;<<` | — | — |
| Concept list | `;>>1.` | `:<<1.` | `::1.` | `:-1.` |
| Descriptor list | `;;>1.` | `;<<1.` | `;;<1.` | `;-1.` |
| Concept multiple choice | `;>>A)` | — | — | `:-A)` |
| Descriptor multiple choice | `;;>A)` | — | — | `;-A)` |

Prefer an ordinary Basic multi-line, list, or multiple-choice card, nested under the Concept, when the learning task does not depend on the card itself being a Concept or Descriptor.

## Code blocks

When code is on the **front**, place the code block in a parent bullet and indent the question below it. When code is on the **back**, use a multi-line card and put the code block in its child bullet; a one-item multi-line card is valid. See [Using Code Blocks on Flashcards](https://help.remnote.com/en/articles/7967360-using-code-blocks-on-flashcards). Do not guess a text representation for rich code blocks if the target import path has not been checked.
