# Design examples

## Source

> A mitochondrion is an organelle in the cytoplasm of eukaryotic cells. It produces most of the cell's ATP through cellular respiration. Plant cells also have chloroplasts, which capture light for photosynthesis.

## Cards

- **Concept, two way.** `Mitochondrion` → organelle that produces most of a cell's ATP. The reverse is answerable: that definition points at one organelle in this source.
- **Descriptor, forward only.** Under Mitochondrion, `location` → cytoplasm of eukaryotic cells. Useful as a property, weak as a reverse prompt ("cytoplasm of eukaryotic cells" is not uniquely a mitochondrion).
- **Basic, forward.** "Which organelle produces most of a cell's ATP?" → Mitochondrion. Distinct from the definition card: this one tests the function, not the category.
- **Leave uncarded.** The chloroplast sentence is context, not a second fact to memorize, unless the user asked to cover photosynthesis too.

Do not also make a Cloze of the definition sentence. It would test the same retrieval as the Concept card.

## Assumption

The source does not say mitochondria are the only site of ATP production. The prompt says "most," matching the source.
