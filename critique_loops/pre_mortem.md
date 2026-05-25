# Pre-Mortem

**Category:** /critique_loops

**One-Line Description:** Before a project starts, imagine it has already failed — then reason backward through the specific causes of failure.

---

## When to Use

- At project kickoff, before significant resources are committed
- Before a major product launch, go-live date, or public announcement
- When a team is unusually confident or aligned — consensus can suppress dissent
- When a strategy has only been reviewed by people who designed it or who benefit from it succeeding
- Before an irreversible decision: a hire, an acquisition, a platform bet, a public commitment

---

## When Not to Use

- For projects already deep in execution where the analysis would surface demoralizing concerns without any ability to change course — save it for the next project kickoff, not mid-sprint
- For routine, low-stakes, or easily reversible decisions where the overhead exceeds the risk
- When the team is already demoralized or pessimistic — adding a formal failure narrative can extinguish momentum that the project actually needs; use `critique_loops/assumption_testing.md` instead to address specific concerns
- When the project has no defined success criteria — pre-mortem needs a clear picture of what winning looks like before it can reason about why winning didn't happen

---

## Explanation

The pre-mortem is a structured technique developed by research psychologist Gary Klein, introduced in the Harvard Business Review in 2007. The premise is simple and counterintuitive: instead of asking a team "what could go wrong?" before a project begins, you ask them to assume the project has already failed catastrophically — and then explain why.

This distinction matters more than it appears. The cognitive mechanism is called **prospective hindsight**, formalized by Mitchell, Russo, and Pennington (1989). Their research showed that when people are asked to explain why a hypothetical event *already happened* — rather than predict whether it *might* happen — they generate significantly more concrete, specific, and accurate failure causes. The shift from "could" to "did" unlocks a different mode of reasoning. Once failure is treated as a known fact, the brain searches for causes rather than probabilities. This produces causes that a risk register or general brainstorm reliably misses.

The practical setup matters as much as the framing. Each participant independently writes down the causes they believe led to the failure before any group discussion. This sequencing is deliberate: it prevents groupthink, ensures minority perspectives are captured, and stops the loudest voice in the room from anchoring the entire analysis. Once written, causes are shared and consolidated.

The pre-mortem is distinct from the post-mortem in a critical way: it happens when you can still act. A post-mortem documents what happened. A pre-mortem changes what happens.

It is also distinct from general inversion (`frameworks/inversion.md`), which maps failure modes for any goal or decision. The pre-mortem is project-specific and time-anchored: it imagines a defined project, at a specific future date, as a completed failure. It is distinct from risk analysis (`decision_models/risk_analysis.md`), which scores risks in neutral probabilistic terms. The pre-mortem does not ask "what are the probabilities?" — it asserts failure as given and demands a narrative explanation. That narrative structure is the mechanism.

In AI application: the technique forces the model into specific past-tense future narrative, which changes the type of output produced. A model asked "what could go wrong?" produces a generic risk list. A model told "the project has already failed — explain why" produces a causal story, and that story contains the specific mechanisms, decisions, and sequence of events that abstract risk categories conceal.

---

## Prompt Template

```text
It is [DATE + 12 MONTHS]. The project has failed.

Project: [PROJECT NAME AND ONE-SENTENCE DESCRIPTION]
Original goal: [WHAT SUCCESS WAS SUPPOSED TO LOOK LIKE]
Team and context: [TEAM SIZE, KEY STAKEHOLDERS, CONSTRAINTS, STAGE]

The headline reads: "[PROJECT NAME] Failed to Deliver — What Went Wrong?"

You were on the team. You watched this happen. Looking back, you can now see exactly how it fell apart.

Step 1 — Failure Narrative (2–3 sentences)
Write the short version of what happened. Not what might have happened — what did happen. Be specific. Name the mechanism, not the category.

Step 2 — Root Causes (produce at least 10)
List the specific causes that led to this failure. Each cause should be:
- Concrete (name the decision, person, assumption, or event — not "poor communication" but "the VP of Engineering and the product lead had misaligned definitions of done that were never surfaced")
- Traceable (something that actually happened or failed to happen, not a vague condition)
- Distinct (do not list variations of the same cause twice)

Format each as: [CAUSE #] — [DESCRIPTION] — [CATEGORY: execution / market / people / technical / external / dependency]

Step 3 — Priority Matrix
For each cause, rate:
- Likelihood this was actually a factor: [LOW / MEDIUM / HIGH]
- Severity of its contribution to failure: [MINOR / SIGNIFICANT / FATAL]

Produce a ranked list: highest (likelihood × severity) first. Flag any cause rated HIGH likelihood + FATAL severity as CRITICAL.

Step 4 — Mitigations
For each CRITICAL cause and any cause rated HIGH + SIGNIFICANT:
- What specific action, taken before [DATE + 3 MONTHS], would have prevented or materially reduced this cause?
- Who would be responsible for that action?
- What early warning signal would have indicated this cause was developing?

Step 5 — The Uncomfortable One
What is the single cause that the team was most likely to already know about but deprioritize, dismiss, or avoid discussing? Name it directly.

Output format: narrative for Steps 1–2, structured table for Step 3, action items for Step 4, single paragraph for Step 5.
```

---

## Input Variables

- `[DATE + 12 MONTHS]` — Set this to approximately one year from today. The specific date makes the hypothetical feel concrete rather than abstract; concreteness is what activates prospective hindsight.
- `[PROJECT NAME AND ONE-SENTENCE DESCRIPTION]` — The specific project being analyzed. Should be scoped enough to have a definable outcome. "Our Q3 enterprise tier launch" is better than "our product work this year."
- `[WHAT SUCCESS WAS SUPPOSED TO LOOK LIKE]` — The target state the project was trying to reach: a metric, a launch date, a delivered capability, a business outcome. Without a clear success definition, failure has no meaning.
- `[TEAM SIZE, KEY STAKEHOLDERS, CONSTRAINTS, STAGE]` — Context the model needs to generate causes that are specific to your situation rather than generic. Include team size, key roles, timeline, budget constraints, dependencies, and any known pressure points.

---

## Example Input

```
It is May 2027. The project has failed.

Project: Enterprise Tier Launch — the release of a new enterprise pricing tier and feature set for our B2B SaaS product, targeting companies with 500+ employees.
Original goal: 10 enterprise contracts signed by end of Q3 2026, generating $400k ARR, with a dedicated sales motion and onboarding workflow in place.
Team and context: 2 engineers, 1 product manager, 1 account executive new to enterprise sales, 1 founder acting as exec sponsor. 6-month timeline. No dedicated customer success function. Existing product built for SMB.
```

---

## Example Output

**Step 1 — Failure Narrative**

> The enterprise tier shipped on time, but we never closed more than two contracts. The product had critical gaps for enterprise buyers — SSO, audit logs, and role-based permissions — that we discovered during the first three demos. We spent the next three months building those features while the sales pipeline went cold. By the time the product was enterprise-ready, the AE had left, the founder was consumed by other fires, and we had no structured follow-up process for the original leads.

**Step 2 — Root Causes (abbreviated)**

> [CAUSE 1] — We scoped the launch without doing a single discovery call with enterprise buyers to understand their baseline requirements — execution
> [CAUSE 2] — The AE had never sold a product at this stage and had no enterprise playbook, no deal qualification framework, and no support — people
> [CAUSE 3] — SSO and role-based permissions were de-scoped from v1 without recording that this created a hard blocker for most enterprise security reviews — technical
> [CAUSE 4] — The founder's involvement as exec sponsor was undefined — no regular check-in, no escalation path — people
> [CAUSE 5] — No customer success function meant there was no one to manage onboarding for the two contracts we did close, creating churn risk that distracted engineering — dependency
> [CAUSE 6] — The $400k ARR target was set without modeling how many deals at what ACV would achieve it — execution
> [CAUSE 7] — We assumed our SMB brand would transfer positively to enterprise buyers; in practice it created credibility concerns — market
> [CAUSE 8] — No competitive analysis was done; two competitors had already launched enterprise tiers with more complete feature sets — market
> [CAUSE 9] — Legal review of the enterprise contract template was estimated at one week; it took six — dependency
> [CAUSE 10] — The team had no shared definition of what "enterprise-ready" meant — execution

**Step 3 — Priority Matrix (top 3)**

| Cause | Likelihood | Severity | Priority |
|---|---|---|---|
| Cause 3 (SSO / permissions de-scoped) | HIGH | FATAL | CRITICAL |
| Cause 1 (no buyer discovery) | HIGH | FATAL | CRITICAL |
| Cause 2 (AE unprepared) | HIGH | SIGNIFICANT | HIGH |

**Step 4 — Mitigations (Cause 1)**

> Action: Conduct 5 discovery calls with enterprise buyers at target companies before scoping the feature set. Define minimum viable enterprise requirements from those calls, not internal assumptions. Owner: Product Manager. Early warning: if the first demo surfaces a feature requirement not in the build plan, discovery was insufficient.

**Step 5 — The Uncomfortable One**

> The team knew the AE had never sold enterprise software and had no playbook. It was mentioned in the kickoff and then not addressed because hiring a more experienced AE felt expensive and "we could figure it out." This was the most predictable and most avoided risk in the entire project.

---

## Quality Checklist

- The failure narrative in Step 1 describes a specific causal sequence, not a vague outcome ("we ran out of time" is not a narrative; "the delayed security review blocked three enterprise contracts that then went cold" is)
- At least one CRITICAL cause was identified — if none surfaced, the prompt context was too vague or the model defaulted to generic risks; push for specificity
- The causes span at least three categories (execution, market, people, technical, external, dependency) — single-category outputs suggest the analysis is incomplete
- Step 5 names something the team already knows but has been avoiding — if it names something new and surprising, it may be the right answer, but probe whether it was actually surfaced before
- The mitigations in Step 4 are actionable before the project launches, not during or after
- The exercise was run with participants writing independently before sharing — if it was done as a group discussion, the groupthink protection is lost

---

## Limitations

- The technique is strongest at project kickoff; it degrades as a course-correction tool once the project is underway, because failure causes become harder to mitigate and easier to rationalize away
- AI-generated pre-mortems lack team dynamics — the real value in Klein's original method comes from diverse participants with different vantage points; a solo AI run captures individual analytical failure modes but will miss interpersonal, political, and organizational ones
- The model may produce causes that are specific-sounding but not genuinely specific to your context — push back on any cause that could apply to any project in any industry
- Prospective hindsight works best when the hypothetical failure feels emotionally real; in text-only AI interactions, this is partially simulated — teams doing a live pre-mortem exercise will generate different and often richer causes
- The technique surfaces causes but does not prioritize action — pair with `decision_models/risk_analysis.md` to score and sequence mitigations rigorously

---

## Compatible Modules

- `frameworks/inversion.md` — sibling technique for general failure-mode mapping across any goal or decision; use inversion for broad surface area, pre-mortem for project-specific depth
- `decision_models/risk_analysis.md` — use to formally score and prioritize the failure causes surfaced by the pre-mortem; the pre-mortem generates the raw list, risk analysis turns it into a scored mitigation plan
- `critique_loops/devils_advocate.md` — assign to pre-empt groupthink during the team discussion phase; a designated devil's advocate ensures minority causes are not dismissed when results are shared
- `workflows/decision_sprint.md` — embed the pre-mortem as the final gate in a decision sprint before a project is formally approved to proceed
