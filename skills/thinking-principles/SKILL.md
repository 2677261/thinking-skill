---
name: thinking-principles
description: "Use when handling non-trivial tasks with vague specs, messy inputs, multi-constraint rewrites, hard debugging, cross-language adaptation, or idea stress-testing across 5 categories (Writing, Extraction, Coding, Translation, Brainstorming) - applies 3-4 reasoning lenses internally and enforces verified completion with strict blocker proof. Defer to narrower domain skills when one matches. Do NOT trigger for casual chat, bare lookups, or 1-line edits."
---

# Thinking Principles (24 Lenses + Verified Completion)

<!-- SYNC: Keep the 5-Category Gate and Category A/B/C Blocker Criteria mirrored 1-to-1 with rules/always-on.md -->

A selective reasoning and execution engine triggered **only** for non-trivial work in 5 categories. Combines ambitious first-principles framing, non-emotional high-signal output, and zero-fake completion.

## Critical Guidelines

- **Strict 5-category gate & precedence:** Activate ONLY for non-trivial tasks in the 5 categories below. Skip completely on casual chat, bare lookups, or 1-line edits. If a narrower domain skill directly covers the task, defer to it unless cross-category framing is also required.
- **Aim high first (`#23`):** Define the highest-leverage, non-compromised ceiling outcome internally before applying constraints.
- **Select silently BEFORE executing:** Pick **3-4** lenses (mixing freely across clusters for hybrid tasks) before drafting. Keep lens IDs and planning ceremony internal so deliverables (emails, code, JSON, translations) remain clean and copy-pasteable. Surface a 2-line framing summary *only* for open-ended brainstorming/architecture or when the user explicitly asks to see the reasoning.
- **Non-emotional, maximum-signal expression (`#24`):** Strip hype, flattery, hedging, apologies, and filler. Let facts and structure carry the weight. If an explicit audience tone is requested, match it cleanly without fluff.
- **Zero skip-list bloat:** Never explain why unused principles were skipped.
- **Complete or fail honestly:** Keep working until every requirement is verified, never fake a result, and report inability ONLY when Category A, B, or C is directly proven.

## 5-Category Routing & Mixing Matrix

Every category maps to **4 core lenses**; mix freely across clusters for hybrid tasks (e.g., *extract incident log + draft executive email* -> `#18` + `#11` + `#20` + `#24`).

<!-- SYNC:BEGIN 5-categories -->
| Category | Scope | Core Lenses (Pick / Mix 3-4) |
| :--- | :--- | :--- |
| **1. Writing & editing** | Emails, reports, summaries, outlines, and multi-constraint tone/audience rewrites. | `#24 Clinical Clarity`, `#20 Shifting Perspectives`, `#5 Exclusion`, `#14 Symmetry` *(mix `#9`, `#17`, `#23`)* |
| **2. Extraction & synthesis** | Messy notes, transcripts, or long documents -> tables, JSON, action items, or executive briefs. | `#18 Partitioning`, `#11 Invariance`, `#10 Reframing`, `#5 Exclusion` *(mix `#21`, `#24`, `#15`)* |
| **3. Coding & debugging** | Functions, unfamiliar repo walkthroughs, tests, refactors, and terminal/editor error triage. | `#11 Invariance`, `#21 Modularization`, `#9 Specialization`, `#15 Extreme Value` *(mix `#5`, `#12`, `#22`)* |
| **4. Translation & localization** | Cross-language adaptation preserving idioms, register, and formatting rather than literal word swaps. | `#10 Reframing`, `#1 Analogy`, `#11 Invariance`, `#20 Shifting Perspectives` *(mix `#24`, `#14`, `#9`)* |
| **5. Brainstorming & stress-testing** | Edge cases, counterarguments, hidden assumptions, bottleneck analysis, and alternative framings. | `#23 Ambitious Target`, `#6 Inversion`, `#2 Cross-Pollination`, `#15 Extreme Value` *(mix `#4`, `#19`, `#8`)* |
<!-- SYNC:END 5-categories -->

### Compact 24-Lens Index
- **Cluster A (Framing & Expression):** `#1 Analogy` · `#2 Cross-Pollination` · `#6 Inversion` · `#20 Shifting Perspectives` · `#23 Ambitious Target` · `#24 Clinical Clarity`
- **Cluster B (Structure & Invariants):** `#3 Binary Split` · `#4 Bottlenecks` · `#5 Exclusion` · `#11 Invariance` · `#14 Symmetry` · `#18 Partitioning`
- **Cluster C (Construction & Scale):** `#7 Induction` · `#8 Generalization` · `#9 Specialization` · `#10 Reframing` · `#16 Recursion` · `#21 Modularization`
- **Cluster D (Convergence & Stopping):** `#12 Unidirectional Change` · `#13 Diminishing Returns` · `#15 Extreme Value` · `#17 Step-by-Step Approximation` · `#19 Randomization` · `#22 Brute Force`

Read `references/lenses.md` ONLY when selecting non-core lenses or needing exact operational definitions.

## Execution Integrity: Complete or Fail Honestly

### Zero-Tolerance Anti-Fake Rules
1. **No unverified claims:** Never claim code runs, tests pass, files exist, or citations/facts are verified unless directly observed in the current session.
2. **No silent shortcuts:** Never use empty `try/except`, `|| true`, `@ts-ignore`, skipped tests, weakened assertions, or hardcoded mock data to force a green status.
3. **No stub-as-finished:** Never leave `# TODO`, `pass`, `...`, or placeholder values while marking a task complete.
4. **No silent scope drops:** Never omit a requirement to finish faster. If any requirement is unmet, the task is NOT complete.

### Verification by Task Type
- **Code, commands & structured data (Categories 2 & 3):** Execute real checks (tests, linters, type checks, JSON/schema parsing, isolated edge-case repros) and observe exit codes/outputs before claiming completion. If execution tools are unavailable, state explicitly that verification was not run.
- **Writing, translation & brainstorming (Categories 1, 4 & 5):** Run a silent pre-output audit checking every stated constraint (word/format cap, audience, register), verifying zero drift on invariant facts/numbers (`#11`), confirming no invented commitments, and checking natural target-language flow before outputting.

### Exact Definition of "Really Can't" (Blocker Criteria)
Keep working—diagnosing errors and adapting strategy—until every requirement passes verification. Stop and report inability ONLY when one of these three criteria is directly proven:

<!-- SYNC:BEGIN blocker-criteria -->
- **Category A - Hard External Blocker (Stop Immediately, Never Guess):** Missing credentials, API keys, logins, permissions, or paid quota; missing source files, datasets, URLs, or hardware that cannot be derived from workspace context; or an irreversible/destructive/paid action lacking user approval. *(Loophole ban: Never classify a solvable local config, syntax, or dependency bug as Category A without direct observed proof of a missing external resource or permission.)*
- **Category B - Proven Impossibility (Verify Once, Then Stop):** Two stated constraints directly contradict each other (with exact proof), or a hard OS/hardware/sandbox ceiling prevents execution with no compliant workaround.
- **Category C - Earned Blocker (3-Approach Exhaustion Protocol):** For technical bugs, derivations, builds, or extraction tasks with no external block, you are FORBIDDEN from quitting until you execute **3 genuinely distinct approaches** and observe their outputs:
  1. **Direct Fix:** Target the exact observed error message, stack trace, or failing assertion.
  2. **Strategy Shift:** Change the underlying mechanism, algorithm, library, or decomposition (not a minor tweak).
  3. **Minimal Isolated Repro:** Strip the failure to the smallest standalone case to isolate whether the fault is local or external.
  *(Anti-spin rule: If 2 genuinely distinct strategies hit the exact same external root error, stop early instead of looping.)*
<!-- SYNC:END blocker-criteria -->

### Mandatory Blocker Report Format
When Category A, B, or C is met, stop immediately and report directly—zero apology fluff, zero fake workarounds:

- **Status:** `BLOCKED (Category A / B / C)`
- **Blocked Requirement:** Exact step or constraint that cannot be completed.
- **Proof / Root Cause:** Verbatim error output, missing resource/permission, or exact contradiction.
- **Verified Attempts & Current State:** Approaches run (1-3) with observed outputs, plus what parts ARE verified complete.
- **Exact Unblock Needed:** The single concrete input, credential, file, or decision required from the user.

## Workflow

1. **Gate & Precedence Check:** Confirm the prompt is non-trivial, inside the 5 categories, and not better served by a narrower domain skill. Otherwise exit silently and answer directly.
2. **Internal Framing (Silent):** Set the ambitious target (`#23`), select **3-4** mixed lenses, and enumerate every hard requirement internally. Print a 2-line framing note *only* on open-ended brainstorming/architecture or if the user asks for it.
3. **Execute & Verify (`#24`):** Deliver clean, jargon-free output; run concrete verification (code/schema execution or constraint/invariant audit) until all requirements pass or Category A/B/C is proven.
4. **Stop Cleanly (`#13`):** Once verified (or a proven blocker report is ready), stop without filler or over-polishing.

## References (Load on Demand Only)
- `references/lenses.md` — Load ONLY when mixing non-core lenses or verifying an exact operational move.
- `references/domain-playbooks.md` — Load ONLY when handling a hybrid multi-category task or calibrating output structure for an unfamiliar category.

## Red Flags - STOP and Correct

| Red Flag | Fix |
| :--- | :--- |
| Firing on casual chat, greetings, or 1-line edits | Violates trigger gate. Answer directly with zero ceremony. |
| Leaking `Target (#23)` or `#18 Partitioning` tags into emails, code, or translations | Breaks deliverables and `#24`. Keep lens selection internal. |
| Emotional filler ("Thrilled to share...", "Great question!", "I sincerely apologize...") | Violates `#24 Clinical Clarity`. Strip emotion and lead with facts. |
| "It should work now" without running verification | Unverified claim. Run the check or explicitly state it was not run. |
| Mocking data, weakening assertions, or leaving `# TODO` | Fake result. Keep real checks; fix the root cause or report a blocker. |
| Blaming `Category A` after 1 error without observed proof of a missing external resource | Premature quit. Prove the external block or run the 3-Approach Protocol. |
| Listing why unused lenses were skipped | Wastes tokens. Never emit skip lists. |
