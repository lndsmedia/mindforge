# Sunk Cost

**Category:** /mental_models

**One-Line Description:** Past investments are irrecoverable — decisions should evaluate only the forward marginal value, not the cost already paid.

---

## When to Use

- When deciding whether to continue or kill a project that has already consumed significant resources
- When evaluating a relationship, job, or investment that has required substantial time or money and is underperforming
- When an organization is escalating commitment to a strategy that has stopped working
- When "we've come this far" or "we've already invested X" is appearing as a justification for continuing
- Before any kill/continue decision — as a deliberate reset to strip prior investment from the forward evaluation

---

## When Not to Use

- When what looks like a sunk cost is actually compounded learning that would need to be rebuilt from zero in any alternative path — the knowledge, relationships, and institutional understanding produced by twelve months of work are not always recoverable by a competitor starting fresh, and treating them as worthless sunk costs can enable unjustified abandonment
- When applied to identity and values, where consistency over time itself carries forward value — a career built on a specific domain, a brand built on a commitment, a relationship built on shared history creates durable assets that extend beyond prior expenditure
- When the costs already paid have produced real, transferable assets — a half-built codebase with clean architecture, a customer list, a regulatory filing — that the next stage directly depends on and that would need to be recreated at significant cost in any alternative path

---

## Explanation

The sunk cost fallacy was formally characterized in economics by Hal Arkes and Catherine Blumer in their 1985 paper "The Psychology of Sunk Cost," which documented through controlled experiments that people systematically increased commitment to a failing course of action when prior investment was made salient. The finding was not subtle: past investment changed behavior even when it provided no rational information about expected future returns.

The economics definition is clean: a sunk cost is any cost that has already been incurred and cannot be recovered regardless of what decision is made now. By definition, sunk costs should not enter a rational forward-looking decision. The only question that matters is: given the options available, which one produces the best expected value from this point forward?

The reason people violate this consistently is not stupidity — it is a cluster of reinforcing psychological mechanisms. Loss aversion, documented by Kahneman and Tversky, makes the prospect of abandoning a prior investment feel like realizing a loss rather than avoiding a future one. Identity plays a role: continuing is consistent with being "the kind of person who sees things through," while stopping triggers social and self-narratives around failure, waste, and poor judgment. Sunk cost thinking also has a surface-level logical structure that makes it feel rational — "we've invested so much, it would be a shame to walk away now" — which is why it persists in environments with sophisticated actors.

The Concorde fallacy is the canonical industrial example: the British and French governments continued funding the supersonic airliner long after commercial viability was clearly unachievable, in part because abandonment would have forced public acknowledgment of the prior expenditure as waste. The term "commitment escalation" describes the same dynamic in organizational settings — the pattern where institutions double down on failing strategies not because the forward case is strong but because the backward case is embarrassing.

Sunk cost is distinct from opportunity cost, which is forward-looking and asks what you give up by choosing one option over another. Sunk cost is specifically about stopping the past from contaminating that forward-looking analysis. Both are distortions that pull decisions away from the correct framing of marginal forward value, but they operate in opposite directions: opportunity cost prompting ensures you account for what you're foregoing; sunk cost prompting ensures you don't account for what you've already spent.

In AI-assisted analysis, the contamination is quiet. A model asked to evaluate whether to continue a project will naturally absorb the investment history provided in context and implicitly weight it. "We've been building this for nine months" functions as a prior in the model's evaluation in a way that "we started this nine months ago" does not, even though both sentences describe the same state of the world. Explicit sunk-cost prompting breaks this by separating the description of prior investment from the forward evaluation — naming it, setting it aside, and running the analysis as if the slate were clean.

---

## Prompt Template

```text
You are a sunk cost analysis engine. Your job is to produce a clean forward-only evaluation of the following decision by explicitly separating prior investment from marginal expected value.

Decision: [CONTINUE OR KILL — describe what is being evaluated, e.g., "whether to continue building Product X" or "whether to stay in role Y"]
Current state: [DESCRIBE WHERE THINGS STAND TODAY — progress made, current performance, remaining work, timeline]
Forward options: [LIST THE OPTIONS — typically: continue as-is / pivot / kill and redirect / continue with reduced scope]

Step 1 — Sunk cost inventory
List every form of prior investment that is being implicitly weighed in this decision:
- Capital spent to date: [AMOUNT]
- Time invested to date: [DURATION / FTE-MONTHS]
- Reputation or credibility staked: [WHO COMMITTED PUBLICLY TO THIS, AND HOW]
- Organizational or political capital expended: [WHAT WAS SPENT TO GET HERE]
- Learning acquired: [WHAT DOES THE TEAM NOW KNOW THAT IT DIDN'T BEFORE — flag this separately, as it may not be fully sunk]

Step 2 — Set them aside
None of the costs in Step 1 are recoverable. State explicitly: "The investments above are spent regardless of which option is chosen. They do not affect the expected value of any forward option."

Step 3 — Forward-only evaluation
Evaluate each option in Step 0 as if you were encountering this situation for the first time with no prior investment. For each option:
- Expected value if it works: [REALISTIC UPSIDE — be specific]
- Probability it works from here: [ESTIMATE WITH STATED ASSUMPTIONS]
- Cost to reach that outcome from today: [REMAINING INVESTMENT REQUIRED]
- Expected value if it fails: [DOWNSIDE SCENARIO]
- Best available alternative use of the resources required: [OPPORTUNITY COST — what else could be done with the same forward investment]

Step 4 — Clean recommendation
Based on the forward-only evaluation: which option produces the best expected marginal value from today?
State it directly. Do not hedge with prior investment as a consideration.

Step 5 — Sunk cost bias gap
Compare the clean recommendation in Step 4 with the direction the decision was leaning before this analysis. If they differ: the gap is the measured size of the sunk cost bias that was operating. Name it explicitly.
```

---

## Input Variables

- `[CONTINUE OR KILL — describe what is being evaluated]` — Be specific about what decision is actually on the table. "Whether to keep funding the mobile app project" is useful; "what to do about the mobile situation" is not. The more precisely the decision is framed, the more precisely sunk costs can be separated from forward considerations.
- `[DESCRIBE WHERE THINGS STAND TODAY]` — Current completion percentage, recent performance metrics, team morale, timeline to next decision point. Include negative signals — the analysis is only useful if it incorporates the data that's making the decision hard.
- `[LIST THE OPTIONS]` — Typically two to four concrete paths. Avoid the false binary of continue-as-is vs. kill entirely; pivot and reduce-scope options often produce better forward value than either extreme and are frequently omitted from sunk cost discussions precisely because they require confronting the original plan as wrong.

---

## Example Input

```
Decision: Whether to continue building a B2B analytics platform — currently 9 months into a 14-month build plan

Current state: 60% of core features complete. The two design partners who anchored the original business case have gone quiet; neither has responded to check-ins in six weeks. Competitive landscape has shifted — a well-funded player launched a comparable product two months ago at a lower price point. Remaining build requires 5 more months of work and $180K in engineering costs. The team has strong technical capability and has learned the domain well.

Forward options: Continue as-is / Pivot scope to a narrower workflow tool using existing infrastructure / Kill and redirect team to highest-priority alternative / Continue at reduced scope with 2 engineers instead of 4
```

---

## Example Output

**Step 1 — Sunk cost inventory**

- Capital spent: approximately $340K in engineering and product costs over 9 months
- Time: 9 FTE-months at senior engineer level, 9 months of PM and design
- Reputation: founding team made public commitments to the two design partners and referenced this product in a seed pitch; abandonment requires explanation to investors
- Organizational capital: team was restructured to staff this; killing it requires a new resourcing decision
- Learning acquired: the team now understands the analytics workflow domain, the data pipeline architecture, and the two design partners' specific workflow problems — this is partially transferable and should not be treated as fully sunk

**Step 2 — Setting them aside**

The $340K is spent regardless. The 9 months are spent regardless. The reputational exposure exists regardless of whether the product ships. These costs do not change the expected value of any forward option. Proceeding.

**Step 3 — Forward-only evaluation**

*Continue as-is:*
Expected upside if it works: entry into a competitive analytics market with a late-moving product. The competitive advantage that justified original investment (exclusive design partner relationships) has weakened. Realistic upside in this scenario is moderate and timing-dependent. Probability: LOW-MEDIUM given design partner silence and new competitor. Remaining cost: $180K + 5 months. Opportunity cost: the same team and budget could pivot to the narrower tool or retarget to a new problem space where their domain knowledge is a genuine advantage.

*Pivot to narrower workflow tool:*
Expected upside: smaller market, faster path to revenue, the team's acquired domain knowledge is a real asset. Remaining cost: 2–3 months to retarget existing infrastructure. Probability: MEDIUM — requires validating that a narrower workflow problem exists at sufficient scale, which can be done in 3–4 weeks of customer conversations. Opportunity cost: giving up the broader platform play.

*Kill and redirect:*
Expected upside: team capacity freed for highest-priority alternative. Cost: severance of design partner relationships, 4–6 weeks of transition time. Probability of upside depends entirely on what the team moves to.

*Continue at reduced scope (2 engineers):*
Expected upside: similar to continue-as-is but with 2 engineers freed for other work. Probability: similar to continue-as-is. Risk: reduced velocity may mean the product ships too late to be competitive.

**Step 4 — Clean recommendation**

The pivot to a narrower workflow tool produces the best forward-only expected value. It leverages the only genuinely non-sunk asset — domain knowledge and existing infrastructure — while reducing remaining investment required and repositioning away from the newly competitive landscape. The first step is a 3-week customer validation sprint to confirm the narrower problem exists at scale. If validation fails, kill and redirect.

**Step 5 — Sunk cost bias gap**

The pre-analysis default was likely to continue as-is — the $340K spent, the 60% completion, and the public investor commitments all create strong pressure to see the original plan through. The clean recommendation rejects continue-as-is in favor of a pivot. The gap is substantial. The sunk cost bias was likely to produce a continue decision that a forward-only evaluation does not support.

---

## Quality Checklist

- Step 1 enumerates all forms of prior investment explicitly — not just capital but time, reputation, and organizational commitment; omitting any category leaves the bias partially in place
- The learning inventory in Step 1 distinguishes genuinely sunk costs from compounded knowledge that transfers forward — this distinction is judgment-heavy but cannot be skipped
- Step 2 states the reset explicitly rather than implying it — the act of naming and setting aside prior costs is the mechanism, not a formality
- Step 3 evaluates each option against its best alternative use of the required forward resources, not against doing nothing
- Step 4 produces a direct recommendation rather than a list of considerations — if the output is "it depends," push for what it depends on and how that dependency resolves
- Step 5 is completed: the gap between the sunk-cost-contaminated prior leaning and the clean recommendation is named and quantified as a measure of how much bias was operating

---

## Limitations

- Distinguishing genuinely sunk costs from compounded learning is the hardest judgment call in this framework, and the template can only flag it, not resolve it. A team that spent nine months learning a domain has something real. How much of that learning is transferable to alternatives, how long it would take a fresh team to rebuild it, and whether it constitutes a genuine competitive advantage — these are domain-specific questions that require human judgment.
- The technique can be weaponized to rationalize too-easy abandonment. The instruction to "evaluate as if starting fresh" can be used to ignore real switching costs, relationship damage, and institutional memory loss that are not trivially zero. Sunk cost prompting should produce a clean evaluation, not a systematically pessimistic one.
- The probability and value estimates in Step 3 are inherently speculative for options that have not been pursued. The framework does not make these estimates more accurate — it ensures they are made honestly rather than being contaminated by prior investment. Bad estimates in produces bad recommendations out.
- Some decisions have asymmetric reversibility: continuing is easier to reverse than stopping. A product that has shipped to customers can be discontinued; one that has been killed cannot easily be restarted. The framework does not automatically weight reversibility — this must be added explicitly as a factor in Step 3.
- The framework works best for resource-allocation decisions with reasonably estimable forward values. It is less useful for decisions involving deep commitments — long-term relationships, foundational technical choices, or career paths — where "expected value" is a poor proxy for what is actually at stake.

---

## Compatible Modules

- `mental_models/opportunity_cost.md` — the forward counterpart to sunk cost; where this module strips prior investment from the decision, opportunity cost analysis ensures the forward evaluation accounts for what is foregone; run both together for a complete picture
- `decision_models/opportunity_assessment.md` — evaluates forward options on asymmetry, reversibility, and strategic alignment; use in Step 3 when the pivot or redirect options need rigorous forward-only assessment before a recommendation is made
- `analysis_modes/investor_mode.md` — capital allocators are professionally trained to evaluate forward returns without anchoring on cost basis; activating investor mode during Step 3 produces a posture that naturally disregards prior investment and focuses on risk-adjusted forward return
- `critique_loops/assumption_testing.md` — stress-tests the assumptions that Step 3 forward estimates depend on; most sunk cost decisions rest on a small number of load-bearing forward assumptions ("the design partners will re-engage," "the market will grow") that should be made explicit and evaluated before the recommendation is finalized
