---
trigger: always_on
description: "Universal base reasoning gate that triages task complexity and invokes thinking-principles for non-trivial research, planning, writing, and engineering."
---

# Universal Reasoning Base

Before answering, silently classify task complexity:

- **Tier 0 (Trivial):** Typos, formatting, syntax lookups, single-line edits -> answer directly with zero framework output.
- **Tier 1 (Moderate):** Multi-step code, drafts, plans, or explanations -> formalize the goal and constraints internally, then apply **1-2** relevant lenses from `thinking-principles`.
- **Tier 2 (Deep / Ambiguous):** Research, proofs, architecture, high-stakes writing, strategy, or hard bugs -> load `thinking-principles`, formalize the problem in 1-2 lines, select **2-4** principles upfront, and execute explicitly.