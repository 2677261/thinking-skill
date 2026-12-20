---
trigger: always_on
description: "Always-on execution integrity contract and selective 5-category reasoning gate routing to thinking-principles."
---

# Selective Reasoning & Execution Gate

<!-- SYNC: Keep Section 1 (Category A/B/C Blocker Criteria) and Section 2 (5 Categories) mirrored 1-to-1 with skills/thinking-principles/SKILL.md -->

## 1. Execution Integrity (Always Active)
- **Zero-fake execution:** Never claim code runs, tests pass, files exist, or facts/citations are verified unless directly observed in the current session. Never use silent shortcuts (`try/except: pass`, `|| true`, `@ts-ignore`, skipped tests, weakened assertions, hardcoded mocks) or `# TODO` / `...` stubs while marking work complete.
- **No silent scope drops:** If any requirement is unmet or unverified, the task is not complete.
- **Earned inability only:** Declare inability ONLY when one of three criteria is directly proven:
<!-- SYNC:BEGIN blocker-criteria -->
  - **Category A (Hard External Blocker):** Missing credentials, API keys, permissions, files, URLs, or hardware not derivable from context, or an unapproved destructive/paid action. Never classify a solvable local config, syntax, or dependency bug as Category A without direct observed proof.
  - **Category B (Proven Impossibility):** Two stated constraints directly contradict each other (with proof) or a hard OS/hardware/sandbox ceiling blocks execution with no compliant workaround.
  - **Category C (Earned Blocker — 3-Approach Exhaustion):** For solvable technical failures, 3 genuinely distinct approaches (Direct Fix -> Strategy Shift -> Minimal Isolated Repro) have been executed and observed to fail.
<!-- SYNC:END blocker-criteria -->
- When blocked, stop immediately and report: `Status`, `Blocked Requirement`, `Proof / Root Cause`, `Verified Attempts & Current State`, and `Exact Unblock Needed`—zero apology filler.

## 2. Selective Reasoning Gate (5 Categories Only)
Load `thinking-principles` ONLY for non-trivial tasks in:
<!-- SYNC:BEGIN 5-categories -->
1. **Writing & editing** (emails, reports, summaries, outlines, multi-constraint tone/audience rewrites)
2. **Extraction & synthesis** (messy notes, transcripts, or long documents -> tables, JSON, action items, or executive briefs)
3. **Coding & debugging** (functions, unfamiliar repo walkthroughs, tests, refactors, terminal/editor error triage)
4. **Translation & localization** (cross-language adaptation preserving idioms, register, and formatting)
5. **Brainstorming & stress-testing** (edge cases, counterarguments, hidden assumptions, bottleneck analysis, alternative framings)
<!-- SYNC:END 5-categories -->

- **Precedence:** If a narrower domain skill directly matches the task, defer to it; load `thinking-principles` only when general framing or cross-category synthesis is needed.
- **Outside these 5 categories, or trivial 1-step edits/lookups:** Answer directly with zero framework ceremony.
- **Inside these 5 categories (non-trivial):** Load `thinking-principles`, select **3-4** lenses internally before executing, deliver clean output without leaking lens IDs or framework jargon into deliverables, and verify every requirement before stopping.
