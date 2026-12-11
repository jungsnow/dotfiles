Trace the code flow starting at: $ARGUMENTS
Config context: <ROCm MI300X, V1 engine, FP8, MLA — edit per run>

Write ONE markdown file to docs/flow/<symbol>.md containing two diagrams:

## 1. Ownership tree (static)
Who constructs/holds whom from the entry class down.
Edge labels: `owns` (attribute), `wraps` (delegation/adapter), `inherits`.

## 2. Call trace (dynamic)
The actual call sequence when the entry point executes, for the config above only.

Rules:
- Every node is a link: [Class.method](relative/path.py#L<line>).
  Open each file and confirm the line number before writing it. Never guess.
- Format as a nested markdown list (2-space indent per level), one node per
  line. Do NOT put the tree inside a fenced code block — links must render.
  You may prefix labels with ├─/└─ glyphs for readability.
- Mark every dynamic dispatch point (registry, factory, ABC→concrete) and
  state which concrete class is selected under the config above.
- Max depth 6; below that, collapse to one summary line. Never descend into
  torch/stdlib internals.
- Omit logging, metrics, validation, argparse plumbing unless they change
  control flow.
- Fan-out over N identical branches (per-layer, per-expert): show one, note ×N.
- End each diagram with ≤6 lines of plain-prose narrative.
- One entry point per invocation. Do not map the whole repo.
