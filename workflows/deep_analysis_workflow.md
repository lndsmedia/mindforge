# Deep Analysis Workflow

**Category:** /workflows
**One-Line Description:** A multi-stage cognitive workflow that combines problem decomposition, systems thinking, assumption testing, and adversarial review into a complete analytical process.

---

## When to Use

- When a high-stakes problem needs comprehensive analysis before a decision
- When you want to chain multiple MindForge modules into a single workflow
- When the stakes are high enough that a single-pass analysis isn't sufficient
- When presenting an analysis to stakeholders who will scrutinize it

---

## When Not to Use

- For time-sensitive decisions where 80% confidence in 1 hour beats 95% in a day — use `decision_sprint.md` instead
- When the problem is already well-understood and only a single dimension needs examination — invoke a targeted module directly
- When you lack the context to populate Stage 1 meaningfully — a weak decomposition poisons all downstream stages
- When the decision is already made and you are seeking post-hoc justification rather than genuine analysis

---

## Modules Used

- `problem_decomposition/issue_tree.md` — decomposes the problem into a MECE tree of sub-questions to structure the entire analysis
- `frameworks/systems_thinking.md` — maps structural dynamics, feedback loops, and leverage points within the problem's environment
- `decision_models/probabilistic_reasoning.md` — assigns calibrated probability estimates to the major uncertainties surfaced in earlier stages
- `analysis_modes/assumption_testing.md` — surfaces explicit, implicit, and meta-assumptions and flags those that are unverified and load-bearing
- `analysis_modes/blind_spot_analysis.md` — checks completeness by identifying perspective, timeframe, and domain gaps in the analysis
- `critique_loops/adversarial_review.md` — stress-tests the full output as a motivated critic before conclusions are finalized

---

## Explanation

Most analytical failures are not failures of intelligence — they are failures of sequence. A smart analyst who jumps straight to conclusions skips the structural work that would have revealed what the problem actually is. Deep Analysis Workflow exists to enforce that sequence. It chains six cognitive operations in a deliberate order so that each stage's output becomes raw material for the next: the issue tree determines what the systems map must account for; the systems map reveals the uncertainties the probability stage must quantify; the probability stage exposes which assumptions are doing the most work; the assumption audit tells the blind spot check where not to look; and the blind spot check gives the adversarial reviewer the angles the analyst has already neglected.

No single module can do this. Issue trees decompose but don't stress-test. Adversarial review attacks but assumes the prior analysis is already coherent. The workflow's value is precisely in the compounding: by the time the adversarial reviewer engages, they are attacking an analysis that has already been structurally decomposed, dynamically mapped, probabilistically grounded, assumption-audited, and gap-checked. The final synthesis then integrates all six outputs rather than summarizing any one of them — producing a conclusion that is both more defensible and more honest about what remains genuinely uncertain.

---

## Prompt Template

```text
You are running a Deep Analysis Workflow. This is a multi-stage process. Complete each stage fully before moving to the next.

Problem: [STATE THE PROBLEM OR QUESTION REQUIRING DEEP ANALYSIS]
Context: [ALL RELEVANT BACKGROUND]

---
STAGE 1 — DECOMPOSITION (Issue Tree)
Break the problem into a MECE issue tree. Identify the top 5 sub-questions to investigate.
[Output the tree]

---
STAGE 2 — SYSTEMS ANALYSIS
Map the key elements, relationships, and feedback loops in the system this problem exists within. Identify the leverage points.
[Output the systems map]

---
STAGE 3 — PROBABILITY ASSESSMENT
For each major uncertainty identified in Stages 1–2, produce a probability estimate with confidence level.
[Output the estimates]

---
STAGE 4 — ASSUMPTION TESTING
Identify all explicit, implicit, and meta-assumptions in the analysis so far. Flag any that are unverified and high-risk.
[Output the assumption audit]

---
STAGE 5 — BLIND SPOT CHECK
What is this analysis not seeing? Identify perspective gaps, timeframe gaps, and domain gaps.
[Output the blind spot report]

---
STAGE 6 — ADVERSARIAL REVIEW
Attack the analysis as a motivated critic. What is the strongest case against the conclusions reached in Stages 1–5?
[Output the adversarial critique]

---
FINAL SYNTHESIS
Given all of the above: what is the most defensible conclusion? What remains genuinely uncertain? What single action is most important?
```

---

## Input Variables

- `[STATE THE PROBLEM OR QUESTION REQUIRING DEEP ANALYSIS]` — A precise, single-sentence statement of the core problem or question. Vague inputs produce vague issue trees; the more specific this is, the more useful Stage 1 becomes.
- `[ALL RELEVANT BACKGROUND]` — Any context the model needs: domain, constraints, key players, historical decisions, available data, time horizon, and who the analysis is for.

---

## Example Input

**Problem:** Should our B2B SaaS company shift pricing from per-seat to usage-based billing for enterprise accounts, and if so, how?

**Context:** We are a 120-person B2B SaaS company with $18M ARR. Roughly 60% of revenue comes from 40 enterprise accounts on flat per-seat contracts. Gross margin is 74%. Over the past two quarters, three enterprise customers have complained that per-seat pricing penalizes adoption, while two others have said it gives them budget predictability. Our largest competitor shifted to usage-based pricing 18 months ago and has publicly reported accelerating net revenue retention. Our sales cycle is currently 90 days for enterprise. The CFO wants a recommendation within two weeks for the annual planning process. The key risk is churn during a pricing transition.

---

## Quality Checklist

- Each stage is completed in full before the next begins — no skipping or collapsing stages into each other
- Stage 1's issue tree is MECE: sub-questions are mutually exclusive and collectively exhaustive, not a loose brainstorm
- Stage 3 probability estimates are explicit (e.g., "65% likely, medium confidence") rather than hedged language ("might," "possibly")
- Stage 4 identifies at least one meta-assumption — an assumption about the analytical process itself, not just the problem domain
- Stage 6 adversarial critique engages with the strongest version of the opposing view, not a strawman
- The Final Synthesis integrates across all six stages rather than restating Stage 6's conclusions or summarizing each stage in sequence

---

## Limitations

- This workflow is time-intensive — reserve for high-stakes decisions
- Quality compounds across stages: a weak Stage 1 produces weak outputs throughout
- Synthesizing across stages requires judgment — the final synthesis should not just summarize but integrate

---

## Compatible Modules

- `workflows/decision_sprint.md` — run after deep analysis when the analysis has clarified the decision space and a time-boxed scoring round is needed to commit to an option
- `workflows/strategic_review_workflow.md` — run as a follow-up when the problem being analyzed has strategic implications for the broader organization
- `critique_loops/adversarial_review.md` — can be run as a standalone follow-up pass if new information emerges after the workflow completes and Stage 6 needs to be re-run independently
