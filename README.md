# Thinking Principles

**24 universal reasoning lenses + zero-fake verified execution for AI agents.**

Silent on casual chat and trivial edits. Activates only for 5 high-value work categories — aiming high, mixing lenses silently in reasoning, delivering non-emotional high-signal output, and never stopping early or faking results.

---

Most reasoning skills fail in three ways: they fire noisily on trivial prompts, leak internal framework jargon into deliverables, or let the agent quit after one error and fake a passing result.

**Thinking Principles** fixes all three in one lightweight package (an optional Always-On Gate + a self-contained Reasoning Skill):

1. **Strict 5-Category Gate & Precedence:** Activates only for non-trivial work in *Writing & editing*, *Extraction & synthesis*, *Coding & debugging*, *Translation & localization*, and *Brainstorming & stress-testing*, while deferring to narrower domain skills when one matches.
2. **24 Mixable Lenses (Progressive & Silent):** `SKILL.md` stays lean with the 5-category routing matrix and a 4-line lens index, loading full operational definitions (`references/lenses.md`) and worked playbooks (`references/domain-playbooks.md`) only on demand—while keeping internal lens tags out of copy-pasteable deliverables.
3. **Complete or Fail Honestly:** Bans mocked/unverified results, defines verification for both code and non-code tasks, and defines "really can't" explicitly via **Category A** (External Blocker), **Category B** (Proven Impossibility), and **Category C** (3-Approach Exhaustion).

---

## 1-Command Universal Install

### Option A: Universal Skills CLI (Self-Contained Skill Only)
```bash
# Install globally across user-level agents (matches Option B scope)
npx skills add 2677261/thinking-skill -g

# Or install into the current project only
npx skills add 2677261/thinking-skill
```

### Option B: Install Both the Skill + Always-On Execution Gate Globally (Recommended)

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

## Strict 5-Category Routing (Mix 3–4 Lenses Internally)

| # | Category | Scope | Core Lenses |
| :--- | :--- | :--- | :--- |
| **1** | **Writing & editing** | Emails, reports, summaries, outlines, tone/audience rewrites | `#24 Clinical Clarity` · `#20 Shifting Perspectives` · `#5 Exclusion` · `#14 Symmetry` |
| **2** | **Extraction & synthesis** | Messy notes, transcripts, long docs -> tables, JSON, action items, briefs | `#18 Partitioning` · `#11 Invariance` · `#10 Reframing` · `#5 Exclusion` |
| **3** | **Coding & debugging** | Functions, repo walkthroughs, tests, refactors, error triage | `#11 Invariance` · `#21 Modularization` · `#9 Specialization` · `#15 Extreme Value` |
| **4** | **Translation & localization** | Idiom and format adaptation across languages (not word-for-word swaps) | `#10 Reframing` · `#1 Analogy` · `#11 Invariance` · `#20 Shifting Perspectives` |
| **5** | **Brainstorming & stress-testing** | Edge cases, counterarguments, hidden assumptions, alternative framings | `#23 Ambitious Target` · `#6 Inversion` · `#2 Cross-Pollination` · `#15 Extreme Value` |

Outside these 5 categories (or for trivial 1-step edits/lookups), the skill stays completely silent.

---

## Verify in 15 Seconds: Before vs. After

### 1. Coding & Debugging — Intermittent WebSocket Race Condition
**Prompt:** *"Users interrupt our voice AI mid-sentence, and 10% of the time old audio plays over the new reply. Fix it."*

| Vanilla Model (Before) | `thinking-principles` (After) |
| :--- | :--- |
| Adds `isPlaying = false` flags and `setTimeout(..., 100)` delays, then claims `"This should fix it."`<br><br>**Result:** Masks the race locally; stale packets still leak at 120 ms. | *Internal lenses:* `#11 Invariance` · `#12 Unidirectional Change` · `#15 Extreme Value`<br><br>1. Attach monotonic `turn_epoch: int` to every packet.<br>2. Unconditionally drop any chunk with `packet.epoch < current_epoch`.<br>3. Run an isolated async test injecting a 15 ms delayed packet after abort and verify exit code `0`.<br><br>**Result:** Race class eliminated and verified. |

### 2. Extraction & Synthesis — Messy Transcript to JSON + Brief
**Prompt:** *"Turn this chaotic 40-minute meeting transcript into JSON action items and a 3-line executive brief."*

| Vanilla Model (Before) | `thinking-principles` (After) |
| :--- | :--- |
| Produces a rambling paragraph summary that blurs tentative ideas with committed tasks and invents an owner when unclear.<br><br>**Result:** Requires manual re-reading before sharing. | *Internal lenses:* `#18 Partitioning` · `#11 Invariance` · `#10 Reframing` · `#5 Exclusion`<br><br>1. Partition into `decisions` / `action_items` / `open_risks`.<br>2. Lock exact dates and owners verbatim; emit `null` instead of guessing missing owners.<br>3. Strip circular banter and validate JSON syntax + 3-line brief.<br><br>**Result:** Machine-parseable JSON with zero fabricated commitments. |

### 3. Writing & Editing — Executive Delay Update
**Prompt:** *"Rewrite this defensive 500-word delay update into a 120-word email for leadership."*

| Vanilla Model (Before) | `thinking-principles` (After) |
| :--- | :--- |
| Opens with `"I sincerely apologize for any inconvenience..."`, buries the new launch date in paragraph 3, and pads with vague reassurance.<br><br>**Result:** Emotional, slow to scan, triggers follow-up emails. | *Internal lenses:* `#24 Clinical Clarity` · `#20 Shifting Perspectives` · `#5 Exclusion` · `#14 Symmetry`<br><br>Delivers a clean, jargon-free email leading with the new date + decision needed, followed by 3 symmetric bullets (**Impact / Cause / Recovery**) verified at `<= 120` words.<br><br>**Result:** Decision-ready in under 20 seconds, ready to paste. |

### 4. Translation & Localization — SaaS Storage Limit Banner
**Prompt:** *"Localize 'Heads up: Your workspace hit its 10 GB storage cap. New uploads are paused until you free up space or upgrade—nothing has been deleted.' into natural Traditional Chinese."*

| Vanilla Model (Before) | `thinking-principles` (After) |
| :--- | :--- |
| Literal calque: `"請注意：您的工作區已觸及它的 10 GB 儲存上限。新上傳已被暫停，直到您釋放空間或升級——沒有任何內容被刪除。"`<br><br>**Result:** Stiff translationese that reads like machine output. | *Internal lenses:* `#10 Reframing` · `#1 Analogy` · `#11 Invariance` · `#20 Shifting Perspectives`<br><br>`工作區已達 10 GB 儲存空間上限。在釋出空間或升級方案前，系統將暫停新檔案上傳；現有資料不會被刪除。`<br><br>**Result:** Native UI register with `10 GB`, paused uploads, and zero-deletion invariant intact. |

### 5. Brainstorming & Stress-Testing — 5-Agent Swarm vs. Single Agent
**Prompt:** *"Stress-test our plan to run a 5-agent coding swarm on a single 16 GB laptop."*

| Vanilla Model (Before) | `thinking-principles` (After) |
| :--- | :--- |
| Lists generic pros/cons and concludes `"Both approaches have merit depending on your needs."`<br><br>**Result:** Misses the hardware bottleneck and file-collision failure mode. | *Internal lenses:* `#23 Ambitious Target` · `#6 Inversion` · `#4 Bottlenecks` · `#2 Cross-Pollination`<br><br>1. Invert to surface the 3 fastest failure modes: RAM/swap thrashing, edit collisions, context drift.<br>2. Count hard memory slots (`16 GB` minus OS/IDE leaves ~8–10 GB).<br>3. Import a compiler-pass model: **1 sequential builder + 1 fresh-context verifier**.<br><br>**Result:** Concrete architecture that beats naive swarms on 16 GB RAM. |

---

## Built-In "Complete or Fail Honestly" Contract

The package bans fake passes (`# TODO`, empty `try/except`, `|| true`, mocked assertions, unverified claims) and allows reporting inability only when a measurable blocker is directly proven:

| Blocker Category | When Stopping Is Allowed | Required Proof |
| :--- | :--- | :--- |
| **A. Hard External Blocker** | Missing credentials/keys/permissions, missing un-derivable files/hardware, or unapproved destructive/paid action *(never for solvable local bugs)* | Direct observed proof of the missing external resource or permission |
| **B. Proven Impossibility** | Direct contradiction between requirements or hard OS/hardware/sandbox ceiling with no compliant workaround | Exact contradiction or verbatim environment error |
| **C. Earned Blocker** | After running 3 genuinely distinct approaches (`Direct Fix` -> `Strategy Shift` -> `Minimal Isolated Repro`) | Verbatim outputs from all 3 approaches + single concrete unblock needed |

---

## The 24 Universal Lenses

| Cluster | Lenses |
| :--- | :--- |
| **A — Framing, Ambition & Expression** | `#1 Analogy` · `#2 Cross-Pollination` *(Phoenician)* · `#6 Inversion` *(Opposite)* · `#20 Shifting Perspectives` · `#23 Ambitious Target` · `#24 Clinical Clarity` |
| **B — Structure & Invariants** | `#3 Binary Split` *(Parity)* · `#4 Bottlenecks` *(Dirichlet)* · `#5 Exclusion` · `#11 Invariance` · `#14 Symmetry` · `#18 Partitioning` *(Coloring)* |
| **C — Construction & Scale** | `#7 Induction` · `#8 Generalization` · `#9 Specialization` · `#10 Reframing` *(Change)* · `#16 Recursion` · `#21 Modularization` |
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
│   └── always-on.md                            # Self-contained execution integrity + 5-category gate
└── skills/
    └── thinking-principles/
        ├── SKILL.md                            # Lean routing matrix + index + verified-completion skill
        └── references/
            ├── lenses.md                       # Full 24-lens operational dictionary (loaded on demand)
            └── domain-playbooks.md             # Worked 5-category + hybrid examples (loaded on demand)
```

## Maintenance Note

`rules/always-on.md` and `skills/thinking-principles/SKILL.md` deliberately mirror the **5-Category Gate** and **Category A/B/C Blocker Criteria** (marked with `SYNC:BEGIN` / `SYNC:END` comments) so Option A (skill-only) and Option B (skill + always-on gate) both work standalone. Update both files together whenever modifying those two contracts.

## License

MIT
