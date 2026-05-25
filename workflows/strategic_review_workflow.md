# Strategic Review Workflow

**Category:** /workflows
**One-Line Description:** A periodic strategic review process combining competitive analysis, second-order effects mapping, and strategic recommendation generation.

---

## When to Use

- Quarterly or annual strategic planning
- When significant market change has occurred
- When a team needs to step back from execution and evaluate direction
- When preparing a strategy presentation for leadership or investors

---

## When Not to Use

- As a substitute for live customer or market signal — this workflow sharpens strategic thinking, but it cannot replace actual conversations with customers, win/loss interviews, or market research; use those inputs to populate the context field, not as a replacement for it
- When the current strategy has never been explicitly stated — running a strategic review against an implicit or contested strategy produces a critique of different things for different people; align on what the current strategy actually is before running this workflow
- In the middle of an execution crisis where the immediate threat requires operational response — strategic review is direction-setting work and requires the cognitive bandwidth to think beyond this week
- As a one-time exercise — a single strategic review is a snapshot; the workflow's value compounds when run on a consistent cadence against a stable set of inputs

---

## Modules Used

- `analysis_modes/strategist_mode.md` — evaluates current positioning, competitive dynamics, and compounding advantages as a strategic practitioner, not an outside observer
- `frameworks/second_order_effects.md` — maps the second and third-order consequences of continuing on the current strategic path, surfacing non-obvious downstream risks and opportunities
- `critique_loops/inversion.md` — identifies the failure modes that would guarantee strategic failure over the review horizon, ranked by likelihood × severity
- `analysis_modes/red_team_mode.md` — attacks the current strategy as a motivated adversary to identify what competitors could exploit and what the strategy's structural vulnerabilities are
- `decision_models/opportunity_assessment.md` — scans for the highest-value strategic opportunities available right now that are not being fully pursued, assessed for asymmetry and strategic fit

---

## Explanation

Execution pressure is the enemy of strategic clarity. Teams that are heads-down shipping, hiring, and closing deals develop a natural strategic drift — the current course continues not because it is right but because it has momentum. Strategic Review Workflow exists to interrupt that drift on a deliberate cadence and force the question: is the direction still correct, and if so, is the organization pursuing it as effectively as possible?

The workflow's five-stage structure is designed to move through four increasingly adversarial lenses before producing recommendations. Strategist Mode establishes the baseline — where are we and why. Second-order effects then asks what happens if we simply continue, including the consequences that won't materialize for 12–24 months. Inversion asks what would kill us, which surfaces the failure modes that optimistic strategic planning systematically ignores. Red Team asks what a motivated competitor would do with the vulnerabilities the first three stages have now identified. Only after that adversarial gauntlet does the opportunity scan run — because opportunities assessed before risks are catalogued tend to be systematically over-valued.

The final recommendations stage is deliberately structured around three verbs — stop, start, accelerate — because strategic value comes from both addition and subtraction. A strategic review that only adds new priorities without identifying what to stop is not strategy; it is an expanded to-do list.

---

## Prompt Template

```text
You are running a Strategic Review Workflow.

Organization/product: [DESCRIBE WHAT IS BEING REVIEWED]
Current strategy (as understood): [STATE THE CURRENT STRATEGIC DIRECTION IN 2–4 SENTENCES]
Time horizon: [WHAT PERIOD ARE YOU REVIEWING FOR? NEXT 12 MONTHS / 3 YEARS?]
Context: [MARKET CONDITIONS, RECENT CHANGES, KEY CHALLENGES]

---
STAGE 1 — STRATEGIC ASSESSMENT (Strategist Mode)
Evaluate current positioning, competitive dynamics, and compounding advantages. Be blunt about weaknesses.

---
STAGE 2 — SECOND-ORDER EFFECTS
For the current strategy: what are the second and third-order consequences of continuing on this path?

---
STAGE 3 — INVERSION
What would guarantee strategic failure over the next 12 months? Rank failure modes by likelihood × severity.

---
STAGE 4 — RED TEAM
Attack the current strategy as a motivated adversary. What would a competitor exploit?

---
STAGE 5 — OPPORTUNITY SCAN
What are the 2–3 highest-value strategic opportunities available right now that aren't being fully pursued?

---
STAGE 6 — STRATEGIC RECOMMENDATIONS
Given the above: what are the 3 most important strategic moves for the next 12 months?
What should be stopped?
What should be started?
What should be accelerated?

Output: a strategic review document, not a list of observations.
```

---

## Input Variables

- `[DESCRIBE WHAT IS BEING REVIEWED]` — The organization, product line, or business unit under review. Include size, market, and stage if relevant (e.g., "Series B developer tools company, 80 employees, focused on mid-market DevOps teams").
- `[STATE THE CURRENT STRATEGIC DIRECTION IN 2–4 SENTENCES]` — The current strategy as understood — where you are competing, how you intend to win, and what the key bets are. If leadership disagrees on this, resolve that disagreement before running the workflow.
- `[WHAT PERIOD ARE YOU REVIEWING FOR? NEXT 12 MONTHS / 3 YEARS?]` — The planning horizon. This calibrates how speculative second-order effects should be and how near-term failure modes should be weighted.
- `[MARKET CONDITIONS, RECENT CHANGES, KEY CHALLENGES]` — The external and internal context: competitive moves, macro shifts, recent wins/losses, team capacity constraints, board priorities, and any signals from customers or the market that are worth weighing.

---

## Example Input

**Organization/product:** A 200-person vertical SaaS company serving mid-market property management firms. $25M ARR, growing 35% YoY, Series C, US-focused, competing against one large incumbent and two well-funded startups.

**Current strategy:** Win mid-market property managers (50–500 units) through superior UX and faster implementation time versus the legacy incumbent. Expand revenue through a marketplace of third-party integrations where we take a transaction fee. Expand into Canada in H2 of this year.

**Time horizon:** Next 18 months.

**Context:** One of our well-funded startup competitors raised a $60M Series C three months ago and has been aggressively undercutting on price. The legacy incumbent recently announced an AI-powered "new platform" with a 2026 release date. Our net revenue retention is 112%, but new logo growth slowed from 12 new logos per month to 8 over the past two quarters. The marketplace has 40 integrations but transaction fee revenue is only $400K ARR — lower than projected. Canada expansion is on track but consuming significant engineering and go-to-market bandwidth.

---

## Quality Checklist

- Stage 1 includes at least one blunt weakness assessment — strategic reviews that only praise current positioning are not useful
- Stage 2 second-order effects reach genuinely to the second and third order, not just restatements of first-order consequences (e.g., not "if we expand to Canada, that takes resources" but "if we expand to Canada and slow new logo growth, our Series D narrative weakens at exactly the moment our competitor's raised round makes investors compare us directly")
- Stage 3 failure modes are ranked explicitly by likelihood × severity, not listed in order of how uncomfortable they are to say
- Stage 4 red team attack is specific — it names what a competitor with particular resources and motives would actually do, not a generic "compete on price and features"
- Stage 6 recommendations include a stop list — if nothing is recommended to stop, the review has not done its job
- The final output reads as a strategic review document with integrated argument, not a concatenated list of stage outputs

---

## Limitations

- Strategic reviews are only as good as the context provided — the more specific the input, the more actionable the output
- Recommendations require organizational buy-in to be implemented — this workflow produces analysis, not politics
- Run this workflow with leadership alignment on the current strategy first, otherwise the review critiques a strategy that isn't actually being followed

---

## Compatible Modules

- `workflows/deep_analysis_workflow.md` — run before the strategic review when one of the strategic challenges identified in the context is complex enough to warrant its own full analytical treatment before being fed into Stage 1
- `workflows/decision_sprint.md` — run after the strategic review to make a time-boxed decision on which of the Stage 6 recommended moves to prioritize first, when the recommendations reveal a genuine trade-off
- `analysis_modes/assumption_testing.md` — pair as a follow-up after Stage 6 to audit the key assumptions embedded in each of the three strategic recommendations before presenting to leadership or investors
