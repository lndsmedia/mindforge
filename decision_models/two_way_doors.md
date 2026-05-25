# Two-Way Doors

**Category:** /decision_models

**One-Line Description:** Classify a decision by reversibility before deciding how much process to apply — most decisions are two-way doors that deserve speed, not rigor.

---

## When to Use

- At the start of any non-routine decision, before choosing how much analysis to apply
- When a team is in analysis paralysis and the decision hasn't moved in days or weeks
- When something feels "high stakes" and you want to check whether it actually is — or whether that feeling is driving unnecessary process
- Before invoking heavy decision frameworks like `risk_analysis.md` or `opportunity_assessment.md`, to confirm the decision warrants them
- When reviewing whether a past decision's process matched its reversibility — especially in post-mortems where slow decisions cost the organization

---

## When Not to Use

- When reversibility is genuinely ambiguous and contested — in that case, the classification itself becomes the analytical work, and this framework won't shortcut it; treat the ambiguity as signal that the decision needs more investigation before classification
- When someone is using "it's a two-way door" to rush a decision that is actually irreversible disguised as reversible — the framework requires honest reversal costing, not a rationalization for speed
- When "we can always undo it later" is hand-wavy and not concretely costed — if you can't describe what reversal actually costs in time, money, relationships, and reputation, the classification hasn't been done

---

## Explanation

In Jeff Bezos's 2015 shareholder letter (and referenced in Amazon's thinking since at least 1997), he drew a distinction that cuts through one of the most common organizational failure modes: treating all decisions with the same level of process regardless of their reversibility.

Type-1 decisions are one-way doors. Once you walk through, you can't go back — or going back is so costly it's functionally irreversible. These deserve careful deliberation, broad input, and slow-moving rigor. Examples include committing the company to a major architectural platform, publicly announcing a strategic pivot, terminating a key founding relationship, or making a public commitment that becomes part of your identity.

Type-2 decisions are two-way doors. You can walk through, look around, and walk back if you don't like what you see. Most decisions are type-2. Examples include pricing experiments, feature launches, hiring decisions (in most cases), organizational structure changes, partnerships with clean exit clauses, and nearly all product bets at an early stage.

The failure Bezos identified is asymmetric: large, complex organizations apply type-1 process to type-2 decisions at scale. Every decision gets the full committee review, the approval chain, the risk assessment. The result is that the organization becomes slow — not because the hard decisions are being carefully managed, but because the easy decisions are getting bureaucratic overhead they don't need. This has compounding costs. Slow type-2 decisions aren't just a productivity drag; they signal to the organization that speed isn't valued, which shapes culture over time.

The opposite failure is real and underweighted: treating a type-1 decision as a type-2 because the initial move feels small. A public commitment is a one-way door even if the announcement seems minor — your identity has shifted and the cost to reverse includes reputation, not just logistics. Burning a key relationship by moving fast is not reversible by apologizing. The classification question to ask is not "can we technically undo this?" but "at what cost, with what damage, and who bears it?"

A third category exists: partially reversible decisions. These are two-way doors with increasing friction — the longer you stay through the door, the harder it becomes to return. Early hires can become culture-setters; pricing changes can train customers; internal reorganizations create political investments that compound over months. This framework forces explicit thinking about the reversal cost at the time of the decision, not retroactively.

**The AI application is direct:** before invoking a heavy analytical framework, classify the decision type first. If it's a clear type-2, make it fast using a small group with authority to reverse. If it's type-1, bring in the full toolkit.

---

## Prompt Template

```text
You are a decision classification engine applying Jeff Bezos's two-way doors framework.

Decision to classify: [DESCRIBE THE DECISION CLEARLY — WHAT IS BEING DECIDED, BY WHOM, AND WITH WHAT ALTERNATIVES]
Context: [RELEVANT BACKGROUND — ORGANIZATION STAGE, RELATIONSHIP HISTORY, PUBLIC VISIBILITY, RESOURCE LEVELS]

Step 1 — Reversal Cost Analysis
Assess the cost to reverse this decision across each axis if it turns out to be wrong:

- Financial cost to reverse: [What would it cost in dollars, budget, or resources to undo this?]
- Time cost to reverse: [How long would it take to return to the pre-decision state? What is lost in that window?]
- Relationship / reputation cost to reverse: [What trust, goodwill, or credibility is damaged if this is reversed? With whom?]
- Identity cost to reverse: [Does this decision change how the organization or individual is perceived, positioned, or committed? Is that change permanent?]
- Lock-in risk: [Does this decision create downstream dependencies, contractual obligations, or path dependencies that limit future options?]

Step 2 — Type Markers
Check against type-1 and type-2 markers:

Type-1 (one-way door) indicators — mark each [YES / NO / PARTIAL]:
- [ ] Public commitment or announcement that creates an expectation
- [ ] Identity change: affects brand, mission, positioning, or reputation
- [ ] Large irrecoverable resource burn (capital, time, headcount)
- [ ] Relationship destruction or damage with key stakeholders if reversed
- [ ] Lock-in: creates technical, contractual, or political dependencies hard to unwind
- [ ] Irreversible precedent: reversal itself signals weakness or instability

Type-2 (two-way door) indicators — mark each [YES / NO / PARTIAL]:
- [ ] Experiment-style: hypothesis can be tested cheaply and reversed cleanly
- [ ] Bounded downside: worst case is small and recoverable
- [ ] No significant external commitment: internal or low-visibility decision
- [ ] Fast feedback loop: you will know quickly if it's wrong
- [ ] Precedent is not set or is easily explained if reversed

Step 3 — Overall Classification
Based on the reversal cost analysis and type markers:

Classification: [TYPE-1 / TYPE-2 / PARTIALLY REVERSIBLE — EXPLAIN]

Rationale: [2–4 sentences explaining why, citing the most significant reversal costs or the specific markers that determined classification. If PARTIALLY REVERSIBLE, describe the friction curve: at what point does the two-way door become a one-way door?]

Step 4 — Recommended Decision Process
Given the classification:

- If TYPE-2: Who is the smallest group that has enough context to decide well? Recommend a decision timeline in days, not weeks. The goal is speed with an explicit reversal trigger.
- If TYPE-1: Recommend invoking `risk_analysis.md` for downside mapping and `opportunity_assessment.md` for upside and alignment validation before deciding. Identify what additional information or stakeholder input is needed.
- If PARTIALLY REVERSIBLE: Recommend a staged approach — make the minimum initial commitment that generates real signal, then set an explicit review date before the friction curve steepens.

Step 5 — Reversal Conditions
Complete the following regardless of decision type:

"We would reverse this decision if: [SPECIFIC CONDITIONS — name the metric, event, or signal that would trigger reversal. Do not leave this blank or vague.]"

"We would know to reverse within: [TIMEFRAME — how long before we'd have enough signal to know if this is wrong?]"

"The reversal process would require: [WHO DECIDES, WHAT STEPS, APPROXIMATE COST AND TIME]"
```

---

## Input Variables

| Variable | Description | Example |
|---|---|---|
| `[DESCRIBE THE DECISION CLEARLY]` | The specific decision being evaluated — state the choice, not just the domain | "Whether to change our pricing from per-seat to usage-based, effective next quarter for new customers" |
| `[RELEVANT BACKGROUND]` | Context that shapes reversal cost — organization stage, public visibility, relationship stakes, resource situation | "25-person B2B SaaS company, Series A, existing customers on annual contracts, pricing page is publicly visible and referenced in sales calls" |

---

## Example Input

**Decision:** Should we change our pricing model from per-seat to usage-based billing for all new customers starting next quarter?

**Context:** 25-person B2B SaaS company, post-Series A, 120 existing customers on annual per-seat contracts, new pricing would apply only to new customers, sales cycle is 6–10 weeks, pricing page is public and referenced in competitive comparisons.

---

## Example Output

**Step 1 — Reversal Cost Analysis**

- Financial cost to reverse: Low-to-moderate. If usage-based pricing produces worse conversion or customer economics, we can revert for the next cohort. No contractual obligation to maintain a pricing model. Engineering cost of implementing metered billing (~3 weeks) is sunk regardless.
- Time cost to reverse: 6–12 months to observe enough new cohort data to know if it's working. Reversing before that risks acting on noise. Time window with degraded data is the real cost.
- Relationship / reputation cost to reverse: Moderate. Prospects in late-stage sales cycles will have been quoted usage-based pricing; reverting mid-cycle creates confusion and signals instability. Existing customers are unaffected (grandfathered), which limits the blast radius significantly.
- Identity cost to reverse: Low. Pricing model is not a brand statement for this company. Competitors use both models; switching back does not signal strategic failure.
- Lock-in risk: Low-to-moderate. New customers sign usage-based contracts; if we revert, migrating them to per-seat creates a renegotiation event that some customers may treat as an opportunity to churn or renegotiate.

**Step 2 — Type Markers**

Type-1 indicators:
- [NO] Public commitment or announcement
- [NO] Identity change
- [PARTIAL] Irrecoverable resource burn — 3-week engineering effort is sunk
- [PARTIAL] Relationship damage — mid-cycle prospects if we reverse within 6 months
- [PARTIAL] Lock-in — new cohort on usage contracts would need renegotiation
- [NO] Irreversible precedent

Type-2 indicators:
- [YES] Experiment-style — new customers only, existing grandfathered
- [YES] Bounded downside — worst case is 1–2 cohorts of new customers on suboptimal pricing
- [PARTIAL] No significant external commitment — pricing page is public but model changes are normalized in SaaS
- [YES] Fast feedback loop — conversion and expansion data within 2–3 sales cycles
- [YES] Precedent not set — pricing model changes are common and expected

**Step 3 — Overall Classification**

**Classification: PARTIALLY REVERSIBLE — initially closer to type-2, with friction increasing over time**

Rationale: The core decision is type-2 — it applies only to new customers, the downside is bounded, and the feedback loop is relatively fast. The friction curve steepens at approximately 12 months, when a meaningful cohort on usage-based contracts creates a renegotiation burden if reverted. The decision should be treated as type-2 now with a mandatory 6-month review before the friction cost rises.

**Step 4 — Recommended Decision Process**

This is type-2 at current stage. Decision authority: VP of Product and VP of Sales, with CEO sign-off given public pricing page visibility. Timeline: decide within 5 business days. Do not convene a full leadership review. Do not commission a market study. Run the experiment.

Before the friction curve steepens at 12 months, invoke `risk_analysis.md` on the full pricing transition if early cohort data is positive — that would be the moment a broader commitment becomes type-1.

**Step 5 — Reversal Conditions**

"We would reverse this decision if: new customer conversion rate drops more than 20% vs. the prior 2-quarter baseline, or average contract value for new cohort is lower than the per-seat equivalent at median seat count after 90 days."

"We would know to reverse within: 2 full sales cycles, approximately 16 weeks from launch."

"The reversal process would require: Product and Sales alignment (1 meeting), engineering rollback to per-seat default (1–2 days), re-quoting any prospects currently in late-stage pipeline (sales team, 1 week). Estimated cost: low."

---

## Quality Checklist

- [ ] Reversal cost is assessed across all four axes — financial, time, relationship/reputation, and identity — not just one
- [ ] Classification is one of three explicit verdicts (TYPE-1 / TYPE-2 / PARTIALLY REVERSIBLE), not left implied
- [ ] Rationale cites the specific markers or reversal costs that drove the classification, not just a general impression
- [ ] For type-2 verdicts: a specific decision timeline and a named small group with authority is recommended — not "decide soon" or "the team should discuss"
- [ ] For type-1 verdicts: specific downstream frameworks are named, not just "do more analysis"
- [ ] Reversal conditions in Step 5 are concrete and observable — not "if things aren't working out"
- [ ] The output does not confuse "technically reversible" with "practically reversible" — reversal cost must be concretely estimated

---

## Limitations

- Reversal cost is frequently underestimated for type-2 decisions. The two-way door framing can produce overconfidence in reversibility — "we can always undo it" is not a cost estimate. The framework only works if the reversal cost is actually calculated, not assumed to be low.
- Some decisions that appear to be two-way doors become one-way doors through compounding commitment. The first time you do something it's reversible; the fifth time, you've set a precedent, built infrastructure around it, and hired people who depend on it. This is the "partially reversible" category, and it's more common than either pure type.
- The classification itself is judgment, not formula. Two people applying this framework to the same decision may reach different classifications — particularly on the relationship/reputation axis, which is highly context-dependent. Disagreements about classification are worth surfacing explicitly rather than papering over.
- The framework does not tell you what to decide — only how much process to apply. A well-classified type-2 decision still requires a decision. Speed without directional judgment is just fast mistakes.
- Used carelessly, this framework can become a tool for bypassing legitimate stakeholder input by classifying controversial decisions as type-2. The classification should be honest, not convenient.

---

## Compatible Modules

- `decision_models/regret_minimization.md` — The natural companion: both are Bezos frameworks, and they work at different timescales. Two-way doors governs process speed; regret minimization governs directional choice for the decisions that survive classification as type-1. Run regret minimization on the type-1 decisions this framework surfaces.
- `decision_models/risk_analysis.md` — The recommended next step for confirmed type-1 decisions. Two-way doors determines whether risk analysis is warranted; risk_analysis.md executes it. Do not skip the classification step — it prevents risk_analysis.md from being applied to decisions that don't need it.
- `decision_models/opportunity_assessment.md` — Pair with type-1 decisions that have a strong upside case. Opportunity_assessment handles the asymmetry and timing analysis that complements risk_analysis.md's downside focus. Together they constitute the full type-1 decision toolkit.
- `workflows/decision_sprint.md` — The operational wrapper for executing two-way door decisions end-to-end. Decision sprint is calibrated for type-2 decisions where speed matters; two_way_doors.md is the classification gate that determines whether to enter the sprint or use a heavier process instead.
