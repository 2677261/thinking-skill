# Domain Playbooks (5-Category + Hybrid Examples)

Worked patterns showing how `thinking-principles` selects **3-4** lenses internally and produces clean, verified, jargon-free deliverables. Read ONLY when handling a hybrid multi-category task or calibrating structure for an unfamiliar category.

---

## 1. Writing & Editing

**Task:** Rewrite a defensive 500-word launch delay email into a <= 120-word executive update.

- **Internal Framing (Silent — Do Not Print):**
  - *Target (`#23`):* Decision-ready in under 20 seconds with zero follow-up ambiguity.
  - *Lenses:* `#24 Clinical Clarity` (cut apologies/hedging), `#20 Shifting Perspectives` (lead with what leadership needs first: new date + decision), `#5 Exclusion` (cut blame history), `#14 Symmetry` (3 parallel bullets: Impact / Cause / Recovery).
  - *Verification:* Word count <= 120, exact dates intact (`#11`), zero apology fluff.
- **Delivered Output:**
  > **Subject:** v2.4 Launch Moved to May 14 — Sign-Off Needed on Scope Cut
  >
  > v2.4 will launch on **May 14** instead of May 7. Please confirm by **Thursday 5 PM** if we should cut offline export from v2.4 to protect this date.
  >
  > - **Impact:** 7-day slip for external release; no SLA penalty or billing impact.
  > - **Cause:** Third-party OAuth migration failed token-refresh load tests at 2x peak traffic.
  > - **Recovery:** Refresh queue rewrite is in code review today; load re-test completes May 11.

---

## 2. Extraction & Synthesis

**Task:** Turn a chaotic 40-minute meeting transcript into machine-parseable JSON action items and a 3-line brief without inventing owners.

- **Internal Framing (Silent — Do Not Print):**
  - *Target (`#23`):* Valid JSON with zero dropped or fabricated commitments.
  - *Lenses:* `#18 Partitioning` (split Decisions / Action Items / Open Risks), `#11 Invariance` (keep exact dates/owners verbatim; emit `null` when owner is unstated), `#10 Reframing` (transcript prose -> strict JSON), `#5 Exclusion` (discard circular banter and unapproved ideas).
  - *Verification:* Validate JSON syntax; cross-check every item against verbatim transcript quotes so tentative ideas are excluded and missing fields stay `null`.
- **Delivered Output:**
  ```json
  {
    "decisions": ["Freeze API v2 schema on 2026-05-03"],
    "action_items": [
      {"task": "Benchmark Redis failover under 10k req/s", "owner": "Maya", "due": "2026-05-05"},
      {"task": "Draft SOC2 evidence checklist", "owner": null, "due": "2026-05-08"}
    ],
    "open_risks": ["SOC2 checklist has no assigned owner; blocks external audit kickoff"]
  }
  ```
  - **Brief:** API v2 schema freezes May 3; Maya owns Redis failover benchmarks due May 5.
  - **Blocker:** SOC2 evidence checklist (due May 8) was raised without an owner and needs assignment before audit kickoff.
  - **Excluded:** Uncommitted pricing-tier brainstorming deferred to next sprint.

---

## 3. Coding & Debugging

**Task:** Eliminate an intermittent race condition where stale audio plays over a new reply after a user interrupts a voice assistant mid-sentence.

- **Internal Framing (Silent — Do Not Print):**
  - *Target (`#23`):* Eliminate the stale-audio race class deterministically rather than masking it with sleeps.
  - *Lenses:* `#11 Invariance` (attach strictly monotonic `turn_epoch: int` to every control/audio packet), `#12 Unidirectional Change` (drop any packet with `packet.epoch < current_epoch` unconditionally), `#15 Extreme Value` (test a late packet arriving 15 ms after abort during scheduled playback).
  - *Verification:* Run an isolated async unit test injecting a delayed stale chunk after `abort()` and observe exit code `0` with zero leaked frames.
- **Delivered Output:**
  1. Replace `isPlaying` booleans and `setTimeout` delays with an atomic integer `current_epoch`.
  2. On barge-in interrupt, increment `current_epoch += 1`, flush the playback buffer, and broadcast `audio_abort(current_epoch)`.
  3. At the audio sink, unconditionally drop any chunk where `chunk.epoch < current_epoch`.
  4. Verify with a deterministic async test: emit chunk `(epoch=1)` delayed 15 ms after `abort()` advances `current_epoch` to `2`; assert `sink.played_frames == []` and confirm test runner exits `0`.

---

## 4. Translation & Localization

**Task:** Localize a crisp English SaaS error banner into natural Traditional Chinese (Hong Kong/Taiwan technical UI register) without sounding machine-translated:
*"Heads up: Your workspace hit its 10 GB storage cap. New uploads are paused until you free up space or upgrade—nothing has been deleted."*

- **Internal Framing (Silent — Do Not Print):**
  - *Target (`#23`):* Native UI microcopy that stays calm, scannable, and exact.
  - *Lenses:* `#10 Reframing` (convert English conversational opener `"Heads up:"` into direct Chinese UI phrasing), `#1 Analogy` (use native SaaS idioms rather than literal calques), `#11 Invariance` (lock exact limit `10 GB`, state `uploads paused`, and reassurance `nothing deleted`), `#20 Shifting Perspectives` (match a hurried user scanning a warning banner).
  - *Verification:* Confirm `10 GB`, paused-upload state, two recovery actions, and zero-deletion guarantee are preserved; verify zero stiff translationese.
- **Delivered Output:**
  > 工作區已達 10 GB 儲存空間上限。在釋出空間或升級方案前，系統將暫停新檔案上傳；現有資料不會被刪除。

---

## 5. Brainstorming & Stress-Testing

**Task:** Stress-test a plan to run a 5-agent parallel coding swarm on a single 16 GB RAM laptop.

- **Framing (Visible 2-line framing allowed for open-ended architecture/brainstorming):**
  - *Target:* Beat naive parallel swarms on both latency and accuracy within 16 GB RAM.
  - *Lenses:* `#6 Inversion` · `#4 Bottlenecks` · `#2 Cross-Pollination`
- **Delivered Output:**
  1. **Three fastest failure modes:** (a) RAM/swap thrashing across 5 concurrent language servers + test runners, (b) overlapping git/file edits creating merge conflicts, (c) shared context drift where agents fix incompatible assumptions.
  2. **Hard capacity math:** OS + IDE + browser take ~6–8 GB; 5 concurrent tool-calling agents + test subprocesses routinely exceed the remaining 8–10 GB, causing OOM kills or 3–5x swap slowdown.
  3. **Higher-leverage architecture (compiler-pass pattern):** Run **1 sequential Builder** + **1 fresh-context Verifier** (read-only diff + test runner). Reserve parallel agents strictly for cleanly partitioned, zero-overlap directories (e.g., independent docs or isolated microservices).

---

## 6. Hybrid Task (Extraction + Writing)

**Task:** Extract root causes from a 200-line raw deployment failure log and draft a 4-sentence status-page incident update for customers.

- **Internal Framing (Silent — Do Not Print):**
  - *Target (`#23`):* Zero internal jargon leaked to customers; exact timestamps and blast radius verified from logs.
  - *Lenses:* `#18 Partitioning` (separate symptom logs, root error, and recovery timestamp), `#11 Invariance` (lock exact UTC window and affected region from log lines), `#20 Shifting Perspectives` (customer cares about impact + resolution, not internal pod names), `#24 Clinical Clarity` (direct factual status copy).
  - *Verification:* Confirm every timestamp and region in the customer message matches verbatim log entries; confirm zero internal stack traces or pod IDs appear in the public update.
- **Delivered Output:**
  **Internal Root-Cause Extract**
  | Field | Observed Value |
  | :--- | :--- |
  | Window (UTC) | `14:02–14:19 UTC` |
  | Blast Radius | `eu-west-1` checkout API (`HTTP 503`) |
  | Root Cause | Connection pool exhausted after migration `20260501_add_idx` locked `orders` table |
  | Recovery | Migration rolled back at `14:16 UTC`; error rate returned to `0%` at `14:19 UTC` |

  **Customer Status Update**
  > Between 14:02 and 14:19 UTC, customers in our EU region experienced intermittent checkout errors. The issue was caused by a database migration that temporarily blocked order processing. We rolled back the change at 14:16 UTC, and all checkout services have been operating normally since 14:19 UTC. No customer order data was lost.
