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
