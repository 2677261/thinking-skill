# Thinking Principles

> **24 universal reasoning lenses + zero-fake verified execution for AI agents.**  
> Silent on casual chat and trivial edits. Activates only for 5 high-value work categories — aiming high, mixing lenses, writing with non-emotional clarity, and never stopping early or faking results.

![Always-On Footprint](https://img.shields.io/badge/Always--On_Gate-~110_tokens-brightgreen)
![Single Skill](https://img.shields.io/badge/Architecture-1_Self--Contained_Skill-blue)
![Compatible](https://img.shields.io/badge/Works_With-Antigravity_%7C_Claude_Code_%7C_Cursor_%7C_Codex_%7C_Gemini_CLI-purple)
![License](https://img.shields.io/badge/License-MIT-lightgrey)

Most reasoning skills fail in three ways: they fire noisily on trivial prompts, stay trapped in one narrow domain, or let the agent quit after one error and fake a passing result.

**Thinking Principles** fixes all three in **one self-contained skill**:
1. **Strict 5-Category Gate:** Activates only for non-trivial work in Writing & editing, Extraction & synthesis, Coding & debugging, Translation & localization, and Brainstorming & stress-testing.
2. **24 Mixable Lenses:** Every category maps to 4 core principles you can mix freely across clusters, anchored by **`#23 Ambitious Target`** and **`#24 Clinical Clarity`** (non-emotional, maximum-signal expression).
3. **Complete or Fail Honestly:** Bans mocked/unverified results and defines **"really can't"** explicitly via **Category A (External Blocker)**, **Category B (Proven Impossibility)**, and **Category C (3-Approach Exhaustion)**.

---

## 1-Command Universal Install

### Option A: Universal Skills CLI (Recommended)
```bash
npx skills add 2677261/thinking-skill
```

### Option B: Install Both the Skill + Selective Always-On Gate

**Windows (PowerShell):**
```powershell
irm [https://raw.githubusercontent.com/2677261/thinking-skill/main/install.ps1](https://raw.githubusercontent.com/2677261/thinking-skill/main/install.ps1) | iex
```

**macOS / Linux:**
```bash
curl -fsSL [https://raw.githubusercontent.com/2677261/thinking-skill/main/install.sh](https://raw.githubusercontent.com/2677261/thinking-skill/main/install.sh) | bash
```

**Target a specific agent** (`auto`, `all`, `antigravity`, `claude`, `cursor`, `codex`, or `gemini`):
```powershell
# Windows PowerShell (e.g., Antigravity only)
& ([scriptblock]::Create((irm [https://raw.githubusercontent.com/2677261/thinking-skill/main/install.ps1](https://raw.githubusercontent.com/2677261/thinking-skill/main/install.ps1)))) -Target antigravity
```
```bash
# macOS / Linux (e.g., Claude Code only)
curl -fsSL [https://raw.githubusercontent.com/2677261/thinking-skill/main/install.sh](https://raw.githubusercontent.com/2677261/thinking-skill/main/install.sh) | bash -s -- claude
```

### Manual Install Paths

| Agent | Skill Directory (`skills/thinking-principles/`) | Always-On Gate (`rules/always-on.md`) |
| :--- | :--- | :--- |
| **Google Antigravity** | `~/.gemini/config/skills/thinking-principles/` | `~/.gemini/config/rules/thinking-principles-base.md` |
| **Claude Code** | `~/.claude/skills/thinking-principles/` | Appended to `~/.claude/CLAUDE.md` |
| **Cursor** | `~/.cursor/skills/thinking-principles/` | `~/.cursor/rules/thinking-principles.mdc` (`alwaysApply: true`) |
| **OpenAI Codex CLI** | `~/.codex/skills/thinking-principles/` | Appended to `~/.codex/AGENTS.md` |
| **Gemini CLI** | `~/.gemini/skills/thinking-principles/` | Appended to `~/.gemini/GEMINI.md` |

---

## Strict 5-Category Routing (Mix 3–4 Lenses Freely)

| Category | Scope | Core Lenses |
| :--- | :--- | :--- |
| **1. Writing & editing** | Emails, reports, summaries, outlines, tone/audience rewrites | `#24 Clinical Clarity` · `#20 Shifting Perspectives` · `#5 Exclusion` · `#14 Symmetry` |
| **2. Extraction & synthesis** | Messy notes, transcripts, long docs -> tables, JSON, action items, briefs | `#18 Coloring` · `#11 Invariance` · `#10 Change` · `#5 Exclusion` |
| **3. Coding & debugging** | Functions, repo walkthroughs, tests, refactors, error triage | `#11 Invariance` · `#21 Modularization` · `#9 Specialization` · `#15 Extreme Value` |
| **4. Translation & localization** | Idiom and format adaptation across languages (not word-for-word swaps) | `#10 Change` · `#1 Analogy` · `#11 Invariance` · `#20 Shifting Perspectives` |
| **5. Brainstorming & stress-testing** | Edge cases, counterarguments, hidden assumptions, alternative framings | `#23 Ambitious Target` · `#6 Opposite` · `#2 Phoenician` · `#15 Extreme Value` |

Outside these 5 categories (or for trivial 1-step edits/lookups), the skill stays completely silent.

---

## Verify in 15 Seconds: Before vs. After

### 1. Coding & Debugging — Intermittent WebSocket Race Condition
**Prompt:** *"Users interrupt our voice AI mid-sentence, and 10% of the time old audio plays over the new reply. Fix it."*

| Vanilla Model (Before) | `thinking-principles` (After) |
| :--- | :--- |
| Adds `isPlaying = false` flags and `setTimeout(..., 100)` delays, then claims *"This should fix it."*<br><br>**Result:** Masks the race locally; stale packets still leak at 120 ms. | **Target (`#23`):** Eliminate the race class deterministically.<br>**Mixed Lenses:** `#11 Invariance` · `#12 Unidirectional Change` · `#15 Extreme Value`<br><br>1. Attach monotonic `turn_epoch: int` to every packet (`#11`).<br>2. Discard any chunk with `packet.epoch < current_epoch` unconditionally (`#12`).<br>3. Run an isolated async test injecting a 15 ms delayed packet after abort (`#15`) and verify exit code `0`.<br><br>**Result:** Race class eliminated and verified. |

---

### 2. Extraction & Synthesis — Messy Transcript to JSON + Brief
**Prompt:** *"Turn this chaotic 40-minute meeting transcript into JSON action items and a 5-line executive brief."*

| Vanilla Model (Before) | `thinking-principles` (After) |
| :--- | :--- |
| Produces a rambling paragraph summary that blurs tentative ideas with committed tasks and invents an owner when unclear.<br><br>**Result:** Requires manual re-reading before sharing. | **Target (`#23`):** Machine-parseable JSON with zero dropped or invented commitments.<br>**Mixed Lenses:** `#18 Coloring` · `#11 Invariance` · `#10 Change` · `#5 Exclusion` · `#24 Clinical Clarity`<br><br>1. Partition into Decisions / Action Items / Open Risks (`#18`).<br>2. Lock exact dates and owners verbatim; mark missing owners `null` instead of guessing (`#11`).<br>3. Strip circular banter and emit clean JSON + 5 crisp lines (`#10`, `#5`, `#24`). |

---

### 3. Writing & Editing — Executive Delay Update
**Prompt:** *"Rewrite this defensive 500-word delay update into a 120-word email for leadership."*

| Vanilla Model (Before) | `thinking-principles` (After) |
| :--- | :--- |
| Opens with *"I sincerely apologize for any inconvenience..."*, buries the new launch date in paragraph 3, and pads with vague reassurance.<br><br>**Result:** Emotional, slow to scan, triggers follow-up emails. | **Target (`#23`):** Decision-ready in under 20 seconds.<br>**Mixed Lenses:** `#24 Clinical Clarity` · `#20 Shifting Perspectives` · `#5 Exclusion` · `#14 Symmetry`<br><br>1. Lead with new date + decision needed (`#20`).<br>2. Strip apologies and hedging (`#24`, `#5`).<br>3. Format into 3 symmetric bullets: **Impact / Cause / Recovery** (`#14`). |

---

### 4. Brainstorming & Stress-Testing — 5-Agent Swarm vs. Single Agent
**Prompt:** *"Stress-test our plan to run a 5-agent coding swarm on a single 16 GB laptop."*

| Vanilla Model (Before) | `thinking-principles` (After) |
| :--- | :--- |
| Lists generic pros/cons and concludes *"Both approaches have merit depending on your needs."*<br><br>**Result:** Misses the hardware bottleneck and file-collision failure mode. | **Target (`#23`):** Beat naive swarms on both latency and accuracy on 16 GB RAM.<br>**Mixed Lenses:** `#23 Ambitious Target` · `#6 Opposite` · `#4 Dirichlet` · `#2 Phoenician`<br><br>1. Invert to list 3 fastest failure modes: VRAM thrashing, edit collisions, context drift (`#6`).<br>2. Count hard memory slots (`#4`).<br>3. Import a compiler-pass model: 1 sequential builder + 1 fresh-context verifier (`#2`). |

---

## Built-In "Complete or Fail Honestly" Contract

The skill bans fake passes (`# TODO`, empty `try/except`, mocked assertions, unverified claims) and allows reporting inability **only** when a measurable blocker is proven:

| Blocker Category | When Stopping Is Allowed | Required Proof |
| :--- | :--- | :--- |
| **A. Hard External Blocker** | Missing credentials/keys/permissions, missing un-derivable files/hardware, or unapproved destructive/paid action | Exact missing resource or permission |
| **B. Proven Impossibility** | Direct contradiction between requirements or hard OS/hardware/sandbox ceiling with no compliant workaround | Exact contradiction or environment error |
| **C. Earned Blocker** | After running **3 genuinely distinct approaches** (Direct Fix -> Strategy Shift -> Minimal Isolated Repro) | Verbatim outputs from all 3 approaches + single concrete unblock needed |

---

## The 24 Universal Lenses

| Cluster | Principles |
| :--- | :--- |
| **A — Framing, Ambition & Expression** | `#1 Analogy` · `#2 Phoenician` · `#6 Opposite` · `#20 Shifting Perspectives` · **`#23 Ambitious Target`** · **`#24 Clinical Clarity`** |
| **B — Structure & Invariants** | `#3 Parity` · `#4 Dirichlet` · `#5 Exclusion` · `#11 Invariance` · `#14 Symmetry` · `#18 Coloring` |
| **C — Construction & Scale** | `#7 Induction` · `#8 Generalization` · `#9 Specialization` · `#10 Change` · `#16 Recursion` · `#21 Modularization` |
| **D — Convergence & Stopping** | `#12 Unidirectional Change` · `#13 Diminishing Returns` · `#15 Extreme Value` · `#17 Step-by-Step Approximation` · `#19 Randomization` · `#22 Brute Force` |

## Repository Structure

```text
thinking-skill/
├── README.md
├── LICENSE
├── install.sh                                  # macOS / Linux 1-command installer
├── install.ps1                                 # Windows PowerShell 1-command installer
├── rules/
│   └── always-on.md                            # Selective 5-category gate + execution integrity
└── skills/
    └── thinking-principles/
        ├── SKILL.md                            # Unified 24-lens + verified-completion skill
        └── references/
            └── domain-playbooks.md             # Worked 5-category mixing examples
```

## License

MIT
