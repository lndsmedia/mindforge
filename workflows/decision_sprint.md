# Decision Sprint

**Category:** /workflows
**One-Line Description:** A rapid, structured decision-making process for making a high-quality decision under time pressure — in one focused session.

---

## When to Use

- When a decision is needed quickly but deserves more than gut feel
- When a team is stuck in analysis paralysis and needs a time-boxed process
- When a decision has been delayed and needs to be forced
- When you want a decision process that can be explained and defended later

---

## When Not to Use

- For irreversible high-stakes decisions where the cost of being wrong is catastrophic — use `deep_analysis_workflow.md` instead; speed is not worth the risk when a wrong choice cannot be undone
- When the available options are poorly defined or not yet fully enumerated — clarify the option set before running the sprint, otherwise the scoring stage ranks apples against fog
- When the team has not aligned on the decision criteria — conflicting unstated criteria will make the scoring stage feel arbitrary and the output will not hold
- When the problem is primarily political rather than analytical — this workflow produces a logical recommendation, not organizational buy-in

---

## Modules Used

- `critique_loops/inversion.md` — identifies failure modes for each option by asking what would make each choice go catastrophically wrong, before any upside is assessed
- `decision_models/risk_analysis.md` — produces a rapid Probability × Impact score for the single biggest risk per option, creating a comparable risk surface across all candidates
- `decision_models/opportunity_assessment.md` — evaluates asymmetry and strategic fit for the top two options, ensuring upside potential is weighed alongside downside risk
- `decision_models/prioritization_engine.md` — scores and ranks all options across four weighted dimensions to produce a defensible recommendation with an explicit rationale

---

## Explanation

Analysis paralysis and reckless speed are both decision-making failures, just at opposite ends of the same spectrum. Decision Sprint exists in the middle: it applies just enough structure to surface the risks and opportunities that matter most, without the multi-hour investment that deep analysis requires. The workflow's design reflects a specific cognitive insight — that the biggest source of poor fast decisions is not insufficient analysis but asymmetric analysis. Teams that rush typically assess only upside (or only downside), skip comparing options on the same criteria, and never articulate the key condition that would make their choice wrong.

The four stages correct this systematically. Inversion forces explicit engagement with failure before any scoring begins, which prevents optimism bias from distorting the rest of the process. Rapid risk assessment creates a numeric risk surface so that gut-feel comparisons are replaced by comparable scores. Opportunity assessment asks the asymmetry question — not just "is the upside good?" but "is the upside/downside ratio better than alternatives?" Scoring then integrates all three prior outputs into a single weighted ranking. The tiebreaker mechanism at the end is intentional: if the scoring is genuinely too close to call, the workflow diagnoses exactly what information is missing and how to get it in 24 hours — rather than producing a false confidence in a coin-flip.

---

## Prompt Template

```text
You are running a Decision Sprint. This is a time-boxed process to reach a high-quality decision quickly. Work through each stage without over-elaborating.

Decision to make: [STATE THE DECISION CLEARLY]
Options available: [LIST THE OPTIONS]
Deadline: [WHEN DOES THIS NEED TO BE DECIDED?]
Context: [RELEVANT BACKGROUND AND CONSTRAINTS]

---
STAGE 1 — INVERSION (5 minutes)
For each option: what are the top 3 failure modes? Rate each HIGH/MEDIUM/LOW.

---
STAGE 2 — RAPID RISK ASSESSMENT (5 minutes)
For each option: what is the single biggest risk? Probability × Impact score (1–25).

---
STAGE 3 — OPPORTUNITY ASSESSMENT (5 minutes)
For the top 2 options: assess asymmetry and strategic fit. Is the upside/downside ratio attractive?

---
STAGE 4 — SCORING (5 minutes)
Score each option:
- Impact: /10
- Effort/Cost: /10 (inverted)
- Risk-adjusted upside: /10
- Strategic fit: /10
Weighted score.

---
DECISION
Based on the above: recommended option, one-sentence rationale, key condition that must hold for this to be right.

If genuinely too close to call: identify the single piece of information that would break the tie and how to get it in 24 hours.
```

---

## Input Variables

- `[STATE THE DECISION CLEARLY]` — A crisp, single-sentence framing of what exactly needs to be decided. Ambiguous decision statements produce options that don't actually resolve the question.
- `[LIST THE OPTIONS]` — The discrete options under consideration. Should be 2–5 well-defined alternatives; if options are fuzzy, sharpen them before starting the sprint.
- `[WHEN DOES THIS NEED TO BE DECIDED?]` — The real deadline. This calibrates how much uncertainty is acceptable — a decision due in 2 hours tolerates more residual uncertainty than one due in 2 weeks.
- `[RELEVANT BACKGROUND AND CONSTRAINTS]` — Key context: budget, prior commitments, stakeholder preferences, non-negotiable constraints, and any prior analysis already done.

---

## Example Input

**Decision to make:** Which engineering hiring approach should we use to fill our two senior backend roles in Q3 — recruiter agency, sourcing in-house, or a referral bounty program?

**Options available:**
1. External recruiting agency (25% fee, faster time-to-fill)
2. In-house sourcing via LinkedIn Recruiter (lower cost, slower, requires eng manager time)
3. Referral bounty program ($10K per hire, relies on existing network)

**Deadline:** Decision needed by end of this week — Q3 headcount planning locks Friday.

**Context:** We have two senior backend roles open. Time-to-fill matters because we have a product milestone in September that requires both engineers to be onboarded. We've used a recruiter agency before with mixed quality results. Our engineering team is 18 people, so the referral network is limited. The in-house approach worked for a mid-level hire 6 months ago but took 3 months. Budget for hiring is $80K total across both roles.

---

## Quality Checklist

- Stage 1 inversion is run for every option, not just the least-favored one — failure modes on preferred options are the most valuable
- Stage 2 produces explicit numeric scores (e.g., "Probability 4 × Impact 5 = 20") rather than qualitative labels
- Stage 3 focuses on the top 2 options and asks the asymmetry question explicitly — not just whether upside exists, but whether its magnitude justifies the risk
- Stage 4 scoring uses the same criteria and scale for every option — no special-casing a preferred option with extra sub-dimensions
- The DECISION section includes a falsifiability condition: the one thing that would make the recommended choice wrong
- If the tiebreaker mechanism is invoked, it names a specific, actionable way to obtain the deciding information — not "do more research"

---

## Limitations

- Speed trades off against depth — use `deep_analysis_workflow.md` for irreversible, high-stakes decisions
- Decision sprints work best when options are well-defined — if options are unclear, define them before running this workflow

---

## Compatible Modules

- `workflows/deep_analysis_workflow.md` — run as a prerequisite when the problem domain is unfamiliar or the stakes are high enough to justify the longer process before compressing into a sprint
- `decision_models/prioritization_engine.md` — can be run as a standalone follow-up if the scoring stage surfaces a close call that warrants a more granular weighted ranking with custom criteria
- `critique_loops/adversarial_review.md` — pair after the DECISION stage to stress-test the recommended option before announcing the choice to stakeholders
