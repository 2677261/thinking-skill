# Thinking Principles

> **22 universal reasoning lenses for AI agents — with automatic complexity triage.**  
> Zero fluff on trivial edits. Structured first-principles rigor on research, planning, writing, and hard bugs.

![Always-On Footprint](https://img.shields.io/badge/Always--On_Rule-~75_tokens-brightgreen)
![Full Skill](https://img.shields.io/badge/Full_Skill-~700_words-blue)
![Compatible](https://img.shields.io/badge/Works_With-Antigravity_%7C_Claude_Code_%7C_Cursor_%7C_Codex_%7C_Gemini_CLI-purple)
![License](https://img.shields.io/badge/License-MIT-lightgrey)

Most reasoning frameworks fail for two reasons: they are **too narrow** (math-only) and **too loud** (running 500 words of ceremony on a 1-line rename).

**Thinking Principles** solves both with a **~75-token always-on gate** that stays silent on trivial Tier 0 edits and activates a **22-lens toolkit** only when a problem genuinely requires structured thinking — across **research, system design, planning, writing, and debugging**.

---

## 1-Command Universal Install

### Option A: Universal Skills CLI (Recommended)
```bash
npx skills add 2677261/thinking-skill
```

### Option B: Install Both the Skill + Always-On Base Rule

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

| Agent | Skill Directory (`skills/thinking-principles/`) | Always-On Base Rule (`rules/always-on.md`) |
| :--- | :--- | :--- |
| **Google Antigravity** | `~/.gemini/config/skills/thinking-principles/` | `~/.gemini/config/rules/thinking-principles-base.md` |
| **Claude Code** | `~/.claude/skills/thinking-principles/` | Appended to `~/.claude/CLAUDE.md` |
| **Cursor** | `~/.cursor/skills/thinking-principles/` | `~/.cursor/rules/thinking-principles.mdc` (`alwaysApply: true`) |
| **OpenAI Codex CLI** | `~/.codex/skills/thinking-principles/` | Appended to `~/.codex/AGENTS.md` |
| **Gemini CLI** | `~/.gemini/skills/thinking-principles/` | Appended to `~/.gemini/GEMINI.md` |

---

## Verify in 15 Seconds: Before vs. After

### 1. Hard Bug — Intermittent WebSocket Race Condition
**Prompt:** *"Users interrupt our voice AI mid-sentence, and 10% of the time old audio plays over the new reply. Fix it."*

| Vanilla Model (Before) | `thinking-principles` (After) |
| :--- | :--- |
| Adds `isPlaying = false` flags, `clearTimeout()`, and `setTimeout(..., 100)` delays across 3 handlers.<br><br>**Result:** Masks the race locally; stale packets already in flight over the WebSocket still trigger playback 120 ms later. | **Lenses:** `#11 Invariance` · `#12 Unidirectional Change` · `#15 Extreme Value`<br><br>1. **Invariant (`#11`):** Every turn gets a strictly monotonic `turn_epoch: int`.<br>2. **Monotone Drop (`#12`):** Any frame arriving with `packet.epoch < current_epoch` is discarded on receipt — no timers or boolean flags.<br>3. **Boundary Test (`#15`):** Verified against worst-case barge-in during a 20 ms pre-scheduled breath SFX.<br><br>**Result:** Eliminates the entire race class in 12 lines. |

---

### 2. Product Roadmap — Solo Dev Shipping a 3-Node MVP in 4 Weeks
**Prompt:** *"Plan a 4-week roadmap to ship a Raspberry Pi + backend + mobile PWA voice companion as a solo developer."*

| Vanilla Model (Before) | `thinking-principles` (After) |
| :--- | :--- |
| Outputs a generic 4-week Gantt list ("Week 1: Setup, Week 2: Core Features, Week 3: Polish, Week 4: Launch") cramming auth, analytics, custom UI themes, and live streaming into one timeline.<br><br>**Result:** Week 3 blows up on integration mismatches across nodes. | **Lenses:** `#6 Opposite` · `#4 Dirichlet` · `#5 Exclusion` · `#21 Modularization`<br><br>1. **Work Backwards (`#6`):** Define 3 binary demo-day pass checks first.<br>2. **Capacity Bound (`#4`):** 4 weeks × 1 dev = max 4 vertical slices; anything beyond forces slippage.<br>3. **Hard Cuts (`#5`):** Explicitly cut auth, cloud sync, and custom animations from v0.<br>4. **Interface Freeze (`#21`):** Lock the shared WebSocket JSON schema on Day 2 before coding any node.<br><br>**Result:** Shippable, integration-safe plan with explicit non-goals. |

---

### 3. Persuasive Memo — Replacing an Over-Engineered Multi-Agent Swarm
**Prompt:** *"Write a short internal memo convincing our team to drop our 5-agent coding swarm for a single agent + verifier."*

| Vanilla Model (Before) | `thinking-principles` (After) |
| :--- | :--- |
| Opens with *"As AI tooling evolves, we must carefully evaluate..."*, lists 5 vague pros/cons, and ends with *"In conclusion, both approaches have merit depending on context."*<br><br>**Result:** Reads like generic AI prose; nobody changes behavior. | **Lenses:** `#20 Shifting Perspectives` · `#9 Specialization` · `#6 Opposite` · `#5 Exclusion`<br><br>1. **Concrete Hook (`#9`):** Opens with last sprint's 3 merge collisions and 3.4× token burn from overlapping edits.<br>2. **Steelman First (`#6`):** Concedes the exact 20% independent-directory regime where parallel agents win.<br>3. **Skeptical Reader (`#20`):** Answers leadership's #1 fear ("Won't one agent miss bugs?") with a fresh-context verifier gate.<br>4. **Ruthless Cut (`#5`):** 240 words total; zero filler transitions.<br><br>**Result:** Crisp, decision-ready memo with a clear policy rule. |

---

### 4. Mathematical Proof — Hamiltonian Path in Every Finite Tournament
**Prompt:** *"Prove that every finite tournament graph has a Hamiltonian path."*

| Vanilla Model (Before) | `thinking-principles` (After) |
| :--- | :--- |
| Attempts a long case-analysis over out-degrees and maximum-length paths, introducing messy sub-cases and hand-waving around cycle reconnection.<br><br>**Result:** 25 lines of fragile casework. | **Lenses:** `#9 Specialization` · `#7 Induction` · `#15 Extreme Value`<br><br>1. **Base (`#9`):** Trivially true for $n = 1$.<br>2. **Inductive Step (`#7`):** Assume $v_1 \to v_2 \to \dots \to v_{n-1}$ exists; introduce new vertex $v$.<br>3. **Extremal Splice (`#15`):** If $v \to v_1$, prepend $v$; if $v_{n-1} \to v$, append $v$. Otherwise let $v_k$ be the **first** vertex with $v \to v_k$. By minimality of $k$, $v_{k-1} \to v$, yielding $v_{k-1} \to v \to v_k$. $\blacksquare$<br><br>**Result:** 4-line airtight proof. |

---

## How Complexity Triage Keeps It Fast

| Tier | Trigger | Behavior | Overhead |
| :--- | :--- | :--- | :--- |
| **Tier 0** | Typos, formatting, syntax lookups, 1-line edits | Answers directly; **zero** framework output | ~0 tokens |
| **Tier 1** | Standard features, drafts, explanations | Silently applies 1–2 lenses internally | Minimal |
| **Tier 2** | Proofs, architecture, roadmaps, hard bugs, high-stakes memos | Formalizes in 1–2 lines, selects **2–4** lenses upfront, executes & stress-tests | Focused |

---

## The 22 Universal Lenses

| Cluster | Principles |
| :--- | :--- |
| **A — Framing & Perspective** | `#1 Analogy` · `#2 Phoenician (Cross-Pollination)` · `#6 Opposite (Inversion)` · `#20 Shifting Perspectives` |
| **B — Structure & Invariants** | `#3 Parity` · `#4 Dirichlet (Bottlenecks)` · `#5 Exclusion` · `#11 Invariance` · `#14 Symmetry` · `#18 Coloring (Partitioning)` |
| **C — Construction & Scale** | `#7 Induction` · `#8 Generalization` · `#9 Specialization` · `#10 Change (Reframing)` · `#16 Recursion` · `#21 Modularization` |
| **D — Convergence & Stopping** | `#12 Unidirectional Change` · `#13 Diminishing Returns` · `#15 Extreme Value` · `#17 Step-by-Step Approximation` · `#19 Randomization` · `#22 Brute Force` |

---

## Repository Structure

```text
thinking-skill/
├── README.md
├── LICENSE
├── install.sh                                  # macOS / Linux 1-command installer
├── install.ps1                                 # Windows PowerShell 1-command installer
├── rules/
│   └── always-on.md                            # ~75-token Tier 0/1/2 triage base rule
└── skills/
    └── thinking-principles/
        ├── SKILL.md                            # Core 22-principle skill (<750 words)
        └── references/
            └── domain-playbooks.md             # Worked examples (loaded on demand)
```

## License

MIT