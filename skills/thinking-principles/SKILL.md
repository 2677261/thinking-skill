---
name: thinking-principles
description: "Use when tackling non-trivial research, math proofs, system design, project planning, writing, or strategic decisions requiring structured multi-step reasoning - selects 2-4 universal principles from a 22-lens framework before acting. Do NOT trigger for trivial edits, bare fact lookups, minimal-diff code fixes (use ponytail), or voice-only email rewrites."
---

# Thinking Principles (22 Universal Lenses)

A domain-agnostic reasoning engine for **research, planning, writing, coding, and decision-making**.

## Critical Guidelines

- **Triage first:** Skip this framework completely on Tier 0 trivial tasks. Never force ceremony onto a 1-line fix.
- **Formalize before acting:** State the exact objective, constraints, and definition of success in 1-3 lines.
- **Select BEFORE solving:** Pick **2-4** load-bearing principles upfront and write one sentence on how each attacks the core bottleneck. Never tack labels onto an already-finished answer.
- **Zero skip-list bloat:** Never list unused principles unless explicitly ruling out a tempting dead-end approach.
- **Verify and stop:** Stress-test the output on a concrete edge case (`#9` / `#15`) and stop polishing once marginal value drops below cost (`#13`).

## Domain Routing Matrix

| Task Domain | Go-To Starting Lenses |
| :--- | :--- |
| **Research & Math Proofs** | `#9 Specialization`, `#11 Invariance`, `#6 Opposite`, `#7 Induction`, `#20 Shifting Perspectives` |
| **Planning & Roadmaps** | `#6 Opposite` (work backwards), `#21 Modularization`, `#4 Dirichlet` (bottlenecks), `#5 Exclusion` (cut scope), `#13 Diminishing Returns` |
| **Writing & Persuasion** | `#20 Shifting Perspectives` (skeptical reader), `#9 Specialization` (concrete story), `#14 Symmetry` (parallel structure), `#5 Exclusion` (cut fluff), `#17 Approximation` |
| **Coding & System Architecture** | `#11 Invariance` (contracts), `#21 Modularization`, `#15 Extreme Value` (peak load/edge cases), `#12 Unidirectional Change` (termination), `#22 Brute Force` (baseline) |
| **Debugging & Root Cause** | `#18 Coloring` (isolate state/variables), `#5 Exclusion` (bisect/eliminate), `#9 Specialization` (minimal repro), `#11 Invariance` (broken assumption) |

## The 22 Universal Principles

### Cluster A - Framing & Perspective
| # | Principle | Universal Move (Research / Planning / Writing / Code) |
| :--- | :--- | :--- |
| 1 | **Analogy** | Map the problem 1-to-1 onto a solved problem, proven template, or mature architecture and transfer the mechanism. |
| 2 | **Phoenician (Cross-Pollination)** | Import and fuse a concept from an unrelated field (beyond 1-to-1 analogy) to create a novel angle or hybrid design. |
| 6 | **Opposite (Inversion)** | Work backwards from the target outcome; prove the contrapositive; steelman the strongest counter-argument; list how to guarantee failure and avoid it. |
| 20 | **Shifting Perspectives** | Flip viewpoint: algebraic <-> geometric, local <-> global, writer <-> skeptical reader, builder <-> end user, static <-> dynamic. |

### Cluster B - Structure, Constraints & Invariants
| # | Principle | Universal Move (Research / Planning / Writing / Code) |
| :--- | :--- | :--- |
| 3 | **Parity** | Split states into crisp binary classes (even/odd, sync/async, reversible/irreversible, signal/noise) to reveal asymmetries or impossibility. |
| 4 | **Dirichlet (Bottlenecks)** | Apply pigeonhole or capacity counting: when demands exceed slots (time, RAM, attention, budget), a collision or trade-off is mathematically forced. |
| 5 | **Exclusion** | Cut what cannot work: eliminate invalid branches, prune non-goals from a plan, or cut weak paragraphs via complementary framing. |
| 11 | **Invariance** | Lock what must NEVER break across every transformation (mathematical invariant, API contract, core thesis, safety guardrail). |
| 14 | **Symmetry** | Exploit repeating structure to halve work, unify interfaces, balance rhetorical structure, or prove equivalence. |
| 18 | **Coloring (Partitioning)** | Label items into conflict-free groups (ownership lanes, dependency tiers, claim types, reader personas) to expose hidden clashes. |

### Cluster C - Construction, Scale & Transformation
| # | Principle | Universal Move (Research / Planning / Writing / Code) |
| :--- | :--- | :--- |
| 7 | **Induction** | Prove or ship a rock-solid base case (MVP / n=1), then define the exact repeatable step that scales from k to k+1. |
| 8 | **Generalization** | Widen a narrow problem into a cleaner overarching principle, reusable library, or stronger thesis that is easier to solve than the messy special case. |
| 9 | **Specialization** | Collapse abstractions into one tiny concrete instance (n=2, one real user, one minimal repro, one vivid example) to see the hidden mechanism. |
| 10 | **Change (Reframing)** | Transform coordinates, data structure, narrative frame, or problem representation until the hard step becomes trivial. |
| 16 | **Recursion** | Break a goal into self-similar subproblems (nested outlines, divide-and-conquer algorithms, milestone trees) solved by the same rule. |
| 21 | **Modularization** | Split into loosely coupled components with explicit boundaries so each section, service, or workstream can be built and verified independently. |

### Cluster D - Convergence, Search & Stopping
| # | Principle | Universal Move (Research / Planning / Writing / Code) |
| :--- | :--- | :--- |
| 12 | **Unidirectional Change** | Define a strictly monotone progress metric (monovariant, error bound, milestone burn-down) that guarantees convergence and prevents loops. |
| 13 | **Diminishing Returns** | Enforce the stopping rule: stop optimizing, researching, or editing once marginal gain falls below time, token, or complexity cost. |
| 15 | **Extreme Value** | Inspect the sharpest boundary (max load, tightest deadline, worst-case input, harshest critic) where hidden flaws surface first. |
| 17 | **Step-by-Step Approximation** | Ship an ugly v0, measure the exact error against the target, and close the gap in tight iterative passes. |
| 19 | **Randomization** | Inject controlled variety (Monte Carlo checks, randomized sampling, wild-card creative prompts) to escape local optima and confirmation bias. |
| 22 | **Brute Force** | Exhaustively enumerate small search spaces or run direct computational checks to falsify assumptions before investing in clever theory. |

## Workflow

1. **Formalize (1-3 lines):** Objective, hard constraints, and acceptance criterion.
2. **Select 2-4 Lenses:** Name the principles from the table above + one sentence each on how they unlock the bottleneck.
3. **Execute:** Tag major steps, sections, or decisions with the driving lens (`[#6]`, `[#21]`, etc.).
4. **Stress-Test & Stop:** Run one quick concrete check (`#9`, `#15`, or `#22`) and stop once diminishing returns hit (`#13`).

For worked examples across Research, Planning, Writing, and Engineering, read `references/domain-playbooks.md` when needed.

## Red Flags - STOP and Correct

| Red Flag | Fix |
| :--- | :--- |
| Explaining why 18 principles do not apply | Delete the skip list. State ONLY the 2-4 active principles. |
| Picking 6+ principles at once | Shallow checklist theater. Cut to the 2-4 load-bearing lenses. |
| Solving first, slapping principle tags on at the end | Defeats the skill. Formalize and pick lenses BEFORE deriving or drafting. |
| Running full ceremony on a simple edit or lookup | Violates `#13`. Drop to Tier 0 and answer directly. |