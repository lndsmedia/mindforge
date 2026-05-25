# Opportunity Cost

**Category:** /mental_models

**One-Line Description:** Evaluate every decision against what you give up — not just whether it produces value in absolute terms.

---

## When to Use

- When saying yes to a project, hire, feature, or initiative and the question being asked is only "is this worth doing?" rather than "is this the best use of this resource?"
- When a "free" option appears to have no downside — money is zero but time, attention, or organizational focus is being consumed
- When allocating a finite resource (engineering sprints, budget quarter, executive bandwidth) across more candidate uses than slots available
- When a sunk-cost trap is suspected — a decision that once made sense is being defended on the basis of past investment rather than current alternatives
- When comparing options that all look positive in isolation and the decision seems easy — the fact that all options are good is exactly when opportunity cost is most likely to be the deciding factor

---

## When Not to Use

- When the decision is genuinely trivial and the cost of analysis exceeds the value of the decision — which brand of office coffee to order does not require an opportunity cost audit
- When the alternatives are not real or accessible — opportunity cost requires that the foregone option was actually available; speculative or counterfactual alternatives that cannot be acted on produce anxiety, not insight
- When the decision is already irreversible and the only open question is how to execute — at that point, the foregone alternatives are gone; the relevant framework shifts to second-order effects and execution optimization
- When applied mechanically to every micro-decision across a team, which installs a drag on velocity that costs more than the decisions it improves

---

## Explanation

Opportunity cost is a foundational concept in classical economics, formalized in the late 19th century and central to every introductory economics course since. The definition is precise: the opportunity cost of a choice is the value of the next-best alternative you gave up to make it. Not the worst alternative. Not the average of all alternatives. The single best one you couldn't also take.

The failure mode this concept addresses is evaluation in isolation. Humans naturally judge options against an implicit baseline of "doing nothing" or "the status quo." A project that generates $500,000 in revenue looks like a win. But if the same team, in the same time, could have generated $900,000 on a different project, the first project is a $400,000 loss — not against doing nothing, but against the available alternative. The absolute return was positive. The relative return was deeply negative.

This failure mode is structurally embedded in how most plans are pitched, approved, and reported. A business case argues for one option. Success criteria are defined for that option. Post-mortems evaluate whether the option delivered. At no stage does the institutional process ask: what did we give up? The answer is assumed to be "nothing much" — which is almost always wrong.

Several domains where this matters acutely:

**Founder time.** A founder spending 20 hours a week on a feature that could be delegated or deprioritized is not making a neutral choice. That 20 hours is the highest-leverage resource in an early-stage company. The question is not "does this feature need to exist?" but "is founder time the right resource to spend on it, given the alternatives?"

**Calendar bloat.** Every meeting accepted has an opportunity cost in the deep-work time it displaces. Calendars fill not because every meeting is worthless, but because acceptances are evaluated against "free time" — which feels costless — rather than against the focused work that free time enables.

**Build vs. buy.** Build decisions are almost always evaluated on whether the internal team can build the capability. The opportunity cost question is different: what will they not build while building this, and is that trade favorable?

In AI-assisted workflows, this failure mode is amplified in a specific way: AI outputs are optimized to argue for the option under consideration. A prompt asking "should we launch a mobile app?" will produce a thorough case for and against the mobile app. It will rarely, without explicit instruction, surface the full value of the alternatives that the same resources could fund. Opportunity cost prompting corrects this by forcing the model to enumerate and value the foregone options before rendering a judgment.

---

## Prompt Template

```text
You are an opportunity cost analyst. Your role is not to evaluate whether [DECISION] is good in absolute terms — it is to evaluate whether [DECISION] is better than the alternatives competing for the same [RESOURCE].

Decision under consideration: [DECISION]
Resource being committed: [RESOURCE — e.g., "$200K budget," "one engineering team for Q3," "founder time for 6 weeks"]
Context: [BRIEF DESCRIPTION OF THE ORGANIZATION, STAGE, OR SITUATION — e.g., "Series A startup, 18 engineers, strong growth in enterprise, weak in SMB"]

Step 1 — Enumerate the alternatives
List every realistic alternative use of [RESOURCE] that is actually available in this context. Do not list speculative or inaccessible options. Aim for 4–8 concrete alternatives. Be specific: not "other projects" but named, describable options.

Step 2 — Estimate the value of each alternative
For each alternative, estimate:
- What it would produce if [RESOURCE] were directed to it instead
- Confidence level in that estimate: [LOW / MEDIUM / HIGH]
- Key assumptions the estimate depends on

Do not sanitize. If an alternative is clearly more valuable than the decision under consideration, say so directly.

Step 3 — Identify the next-best alternative
From Step 2, identify the single highest-value alternative. This is the opportunity cost of [DECISION].

Step 4 — Revised judgment
With the opportunity cost now explicit:
- Is [DECISION] still the best use of [RESOURCE]?
- If yes: by how much does it beat the next-best alternative, and is that margin robust?
- If no: what would need to change about [DECISION] to make it competitive, or should [RESOURCE] be redirected?

State your conclusion directly. Do not hedge with "it depends" unless you specify what it depends on and how that dependency resolves the tradeoff.
```

---

## Input Variables

- `[DECISION]` — The choice being evaluated. Should be stated as a specific action, not a category. "Build a mobile app in Q3" is useful; "think about mobile" is not.
- `[RESOURCE]` — The finite resource being allocated by this decision. Specify the unit: dollar amount, time window, headcount, or named individual's attention. The more precisely bounded the resource, the more tractable the alternatives enumeration.
- `[BRIEF DESCRIPTION OF THE ORGANIZATION, STAGE, OR SITUATION]` — Context that bounds which alternatives are realistic. A 10-person seed-stage company and a 500-person Series C company have completely different feasible alternative sets for the same resource. Without this, the model will generate generic alternatives that don't reflect actual constraints.

---

## Example Input

```
Decision: Spend Q3 (12 weeks) building a native mobile app for our existing product
Resource: One cross-functional team of 5 (2 engineers, 1 designer, 1 PM, 1 QA) for the full quarter
Context: B2B SaaS, 800 customers, 85% desktop usage, ARR $3.2M, currently losing deals to a competitor with stronger reporting features, mobile was requested by 12% of surveyed customers
```

---

## Example Output

**Step 1 — Alternatives enumerated**

1. Close the reporting feature gap with the competitor (requires ~8 weeks of the same team)
2. Build a self-serve onboarding flow to reduce CAC (estimated 6–8 weeks)
3. Invest in API improvements to unlock integration partnerships (10–12 weeks)
4. Reduce engineering scope to 50% and redirect PM + designer to enterprise deal support for the quarter
5. Defer all product work and run a 12-week customer development sprint to revalidate the roadmap

**Step 2 — Value estimates**

1. Reporting gap: HIGH confidence this is an active deal-loss driver. Closing it likely recovers 20–30% of deals currently lost to the competitor. Assumption: loss analysis data is accurate.
2. Self-serve onboarding: MEDIUM confidence. Could reduce CAC by 15–25% if the friction point is actually in onboarding rather than activation. Needs validation.
3. API / integrations: LOW confidence on timeline and revenue impact. Partnership deals are slow to close; Q3 investment may not show revenue impact until Q1 next year.
4. Redirect to deal support: MEDIUM confidence. May accelerate 3–5 enterprise deals in late stages; hard to estimate revenue without knowing pipeline specifics.
5. Customer development: not a revenue-generating alternative; de-risks subsequent quarter decisions.

**Step 3 — Next-best alternative**

The reporting feature gap is the highest-confidence, highest-immediate-revenue alternative. It addresses a known, active deal-loss driver in less time than the mobile app build. This is the opportunity cost of the mobile app decision.

**Step 4 — Revised judgment**

The mobile app is not the best use of this team in Q3. Mobile was requested by 12% of surveyed customers; the reporting gap is causing active deal losses with no equivalent data on scale. The opportunity cost — a faster, higher-confidence revenue recovery — outweighs the mobile app on current evidence. Redirect to reporting features unless: (a) mobile requests are concentrated in the enterprise segment where deal sizes justify it, or (b) a mobile-first competitor is entering the market in Q4 and defensive positioning is needed.

---

## Quality Checklist

- Step 1 produces alternatives that are genuinely accessible given the stated resource and context — not aspirational or hypothetical options
- Step 2 assigns a confidence level to each estimate and states the key assumption it rests on — estimates without stated assumptions are ungrounded
- Step 3 names a single next-best alternative rather than a list; if multiple alternatives are close in value, the prompt should be re-run with tighter resource scoping
- Step 4 renders a direct judgment — not "consider the tradeoffs" but an actual recommendation with the reasoning made explicit
- The decision being evaluated is stated specifically enough that the alternatives are bounded; vague decisions produce generic alternatives
- If the decision survives the opportunity cost analysis, the output should say by how much and why — not just "yes, proceed"

---

## Limitations

- Estimating the value of unchosen options is inherently speculative. The analysis is only as good as the quality of the estimates in Step 2. Treat the output as a structured prompt for investigation, not a precise calculation.
- Enumerating alternatives requires domain knowledge the model may not have. For specialized contexts (specific markets, named competitors, internal resource constraints), the quality of Step 1 degrades without rich context input. Garbage alternatives in produces garbage judgment out.
- Applied to every decision, opportunity cost analysis produces paralysis. It is a high-value tool for high-stakes resource allocations — not a framework for continuous micro-optimization. Knowing when not to apply it (see above) is as important as knowing how to apply it.
- The framework is backward-looking in one important sense: it evaluates alternatives as they exist now. A decision made today about a resource committed for six months is evaluated against alternatives visible today, not the ones that will become visible in month three. This creates a bias toward options with clearer near-term value over high-variance long-bets that are harder to estimate in Step 2.

---

## Compatible Modules

- `decision_models/prioritization_engine.md` — when the opportunity cost analysis surfaces multiple competitive alternatives, a prioritization framework provides the scoring methodology to rank them systematically
- `decision_models/opportunity_assessment.md` — evaluates whether individual options are worth pursuing before the comparative analysis; use upstream to filter alternatives in Step 1 to those that clear a minimum viability threshold
- `analysis_modes/operator_mode.md` — forces structured execution discipline on the analysis; prevents the Step 4 judgment from being softened into hedged observations rather than a clear recommendation
- `frameworks/second_order_effects.md` — once an opportunity cost analysis redirects a decision, second-order effects analysis stress-tests whether the newly preferred alternative produces downstream consequences that erode its advantage
