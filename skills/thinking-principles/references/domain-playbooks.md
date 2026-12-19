# Domain Playbooks (Worked Examples)

Reference patterns showing how `thinking-principles` applies across four core domains. Load only when an example of multi-lens execution is needed.

---

## 1. Research & Mathematical Proof

**Task:** Prove that every finite tournament graph has a Hamiltonian path.

- **Formalization:** Given a complete directed graph on $n \ge 1$ vertices (for every pair $u \ne v$, either $u \to v$ or $v \to u$), prove there exists a directed path visiting every vertex exactly once.
- **Selected Lenses:**
  - `#9 Specialization`: Verify $n = 1, 2, 3$ to observe how a new vertex splices into an existing path.
  - `#7 Induction`: Assume a Hamiltonian path on $n - 1$ vertices and extend to $n$.
  - `#15 Extreme Value`: Pick the first vertex along the path beaten by the new vertex $v$.
- **Execution:**
  - Base case $n = 1$ holds trivially (`[#9]`).
  - Assume $v_1 \to v_2 \to \dots \to v_{n-1}$ exists (`[#7]`), and introduce a new vertex $v$.
  - If $v \to v_1$, prepend $v$; if $v_{n-1} \to v$, append $v$.
  - Otherwise, let $v_k$ be the **earliest** vertex along the path such that $v \to v_k$ (`[#15]`). Because $k > 1$ is minimal, $v_{k-1} \to v$, giving the valid splice $v_{k-1} \to v \to v_k$.

---

## 2. Project Planning & Roadmaps

**Task:** Ship a 3-node hardware + AI voice companion MVP in 4 weeks as a solo developer.

- **Formalization:** Deliver one end-to-end voice demo across edge mic node, backend inference server, and mobile client within 4 weeks with zero team dependencies.
- **Selected Lenses:**
  - `#6 Opposite`: Work backwards from binary demo-day pass checks so every week serves the demo.
  - `#4 Dirichlet`: Bound scope to hard solo-dev capacity (4 weeks = max 4 vertical slices).
  - `#5 Exclusion`: Explicitly cut non-MVP features so scope creep cannot stall Week 3.
  - `#21 Modularization`: Freeze the shared JSON WebSocket contract on Day 2 before building any node.
- **Execution:**
  - **Demo-Day Acceptance (`[#6]`):** Spoken prompt -> transcribed -> reply audio plays within 2 seconds -> interruption stops playback cleanly.
  - **Capacity Cap (`[#4]`):** Week 1 schema + audio capture, Week 2 ASR + echo loop, Week 3 LLM + TTS, Week 4 hardware polish.
  - **Explicit Non-Goals (`[#5]`):** Cut user auth, cloud sync, analytics, and custom themes from v0.
  - **Contract Lock (`[#21]`):** Validate every node against one versioned JSON schema and mock payload suite.

---

## 3. Writing & Persuasive Memos

**Task:** Write a short internal memo convincing an engineering team to replace a 5-agent coding swarm with a single agent plus a fresh-context verifier.

- **Formalization:** Persuade skeptical tech leads in under 300 words to adopt a single-agent default without sounding anti-automation.
- **Selected Lenses:**
  - `#9 Specialization`: Open with one concrete sprint failure instead of abstract AI commentary.
  - `#6 Opposite`: Steelman the exact scenario where parallel agents actually win before arguing against them.
  - `#20 Shifting Perspectives`: Address leadership's main fear ("won't one agent miss bugs?") directly.
  - `#5 Exclusion`: Cut filler intros, throat-clearing, and hedging conclusions.
- **Execution:**
  - Lead with last sprint's 3 overlapping merge conflicts and 3.4x token burn (`[#9]`).
  - Concede immediately that parallel swarms win on cleanly partitioned, independent directories (`[#6]`).
  - Propose **1 Builder + 1 Fresh Verifier** to catch confirmation bias without file collisions (`[#20]`).
  - Trim every sentence that does not change the reader's decision (`[#5]`).

---

## 4. Engineering & Debugging

**Task:** Eliminate intermittent race conditions where stale audio plays over a new reply after a user interrupts a voice assistant mid-sentence.

- **Formalization:** Guarantee that once a barge-in interrupt fires, zero audio frames from the canceled turn can play, regardless of network jitter or async scheduling.
- **Selected Lenses:**
  - `#11 Invariance`: Attach a strictly monotonic `turn_epoch` integer to every control and audio packet.
  - `#12 Unidirectional Change`: Reject any packet with `packet.epoch < current_epoch` unconditionally—state only moves forward.
  - `#15 Extreme Value`: Test the sharpest timing boundary (interrupt arriving mid-playback of a 20 ms pre-scheduled breath SFX).
- **Execution:**
  - Increment `turn_epoch` atomically on interrupt and broadcast `audio_abort(epoch)` (`[#11]`).
  - Drop all queued or late-arriving frames whose epoch lags `current_epoch`, replacing brittle `isPlaying` booleans and timeout hacks (`[#12]`).
  - Write a deterministic unit test injecting a delayed stale chunk 15 ms after abort to prove zero audio leak (`[#15]`).