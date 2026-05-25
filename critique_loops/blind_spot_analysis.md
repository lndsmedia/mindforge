# Blind Spot Analysis

**Category:** /critique_loops
**One-Line Description:** Identify what a plan, analysis, or thinker is systematically not seeing — the categories of risk, perspective, or information that are structurally absent.

---

## When to Use

- After completing an analysis, to check what's missing
- When a team has consistent blind spots (e.g., always underestimates execution, always ignores customer perspective)
- When a plan is optimized for one stakeholder and ignores others
- When you want to stress-test completeness, not just correctness
- When previous analyses in this domain have failed in unexpected ways

---

## When Not to Use

- When the immediate task is doing the analysis well, not auditing for what's missing — blind spot work is a follow-up step
- When the analysis is still in early formation and the priority is developing ideas rather than auditing for absence
- When time constraints require action on current information rather than gap-filling research

---

## Explanation

A blind spot is not a mistake — it's a systematic absence. It's not that the analysis got something wrong; it's that there's a whole category of consideration that isn't in the analysis at all. Blind spots are harder to catch than errors because you're looking for what isn't there.

Common structural blind spots:
- **Perspective gaps:** who is affected by this that isn't represented in the analysis?
- **Timeframe gaps:** what is only visible on a longer or shorter horizon?
- **Domain gaps:** what expertise would a specialist bring that the generalist missed?
- **Assumption gaps:** what is the analysis treating as fixed that is actually a variable?
- **Incentive gaps:** whose interests does this serve, and whose does it conflict with?

---

## Prompt Template

```text
You are a blind spot analyst. Your job is not to evaluate the quality of this analysis — it is to find what is structurally absent from it.

Analysis or plan to evaluate:
[PASTE THE ANALYSIS, PLAN, OR OUTPUT]
Domain/context: [WHAT IS THIS ANALYSIS ABOUT?]

Audit for blind spots across these categories:

1. Perspective Gaps
   - Whose perspective is missing from this analysis?
   - Who is affected by this that isn't represented?
   - What would a different stakeholder (customer, employee, regulator, competitor) see that isn't here?

2. Timeframe Gaps
   - What is only visible on a longer horizon (5–10 years)?
   - What is only visible on a shorter horizon (30–90 days)?
   - Is the analysis optimized for the wrong time scale?

3. Domain Expertise Gaps
   - What would a specialist in [RELEVANT DOMAIN] see that a generalist would miss?
   - What technical, legal, cultural, or operational knowledge is assumed but not present?

4. Assumption Gaps
   - What is this analysis treating as fixed that might actually change?
   - What "of course" beliefs might not hold in this context?

5. Incentive and Power Gaps
   - Whose interests does this analysis serve?
   - Who has power over the outcome that isn't accounted for?
   - What might a motivated opponent do that isn't modeled?

Output: A prioritized list of blind spots, each with a one-sentence description of what filling it would change about the analysis.
```

---

## Input Variables

| Variable | Description | Example |
|---|---|---|
| `[PASTE THE ANALYSIS, PLAN, OR OUTPUT]` | The completed artifact to audit for structural absences | A product strategy doc, market analysis, or project plan |
| `[WHAT IS THIS ANALYSIS ABOUT?]` | Domain and context so the auditor can apply relevant expert lenses | "B2B SaaS pricing strategy for enterprise customers" |
| `[RELEVANT DOMAIN]` | Specialist field most likely to surface domain-specific gaps | "Legal / compliance", "supply chain operations", "behavioral economics" |

---

## Example Input

**Analysis or plan to evaluate:**
> Our go-to-market plan focuses on direct sales to mid-market companies (100–500 employees) in the US. We will hire 10 AEs in Q1, target inbound leads from content marketing, and aim for $2M ARR by end of year. Pricing is $50/seat/month. Win rate from pilot is 30%.

**Domain/context:** B2B SaaS go-to-market strategy for a workflow automation tool

---

## Example Output

**Blind Spots Identified (prioritized):**

1. **Perspective gap — customers not yet acquired:** The plan models current pilot customers, who self-selected. It does not model why the 70% who evaluated and did not buy declined. Understanding loss reasons could invalidate the pricing or ICP assumptions entirely.

2. **Timeframe gap — short horizon only:** The plan is optimized for 12-month ARR. There is no model for churn, expansion revenue, or customer lifetime value. Hitting $2M ARR with high churn may be worse than slower growth with strong retention.

3. **Incentive gap — AE incentives vs. company health:** A 10-AE team incentivized on closed ARR may oversell, close poor-fit customers, and inflate Q1 numbers while creating churn in Q3. This incentive misalignment is not modeled.

4. **Domain gap — legal/compliance:** No mention of data residency, SOC 2, or procurement processes that enterprise-adjacent mid-market buyers routinely require. A compliance gap can stall or kill deals that are otherwise won.

5. **Assumption gap — content marketing lead volume:** The plan assumes inbound leads will materialize from content. This is treated as a fixed input, not a variable with its own dependencies (SEO timelines, content team capacity, keyword competition).

---

## Quality Checklist

- Each blind spot names a structural category (perspective, timeframe, domain, assumption, incentive), not just a missing detail
- Each entry includes a one-sentence statement of what filling it would change about the analysis
- The output is prioritized — the most consequential gaps appear first
- Gaps are framed as absences, not errors; the tone is diagnostic, not accusatory
- At least one gap is non-obvious — something the analyst likely would not self-identify
- The audit covers all five structural categories, even if some yield no critical findings

---

## Limitations

- Blind spot analysis is recursive — the analysis of blind spots also has blind spots
- Most useful when the auditor has different context or background than the analyst
- Produces questions, not answers — follow-up research is required to fill the identified gaps

---

## Compatible Modules

- `critique_loops/adversarial_review.md` — adversarial review attacks what's present; blind spot analysis finds what's absent; run both for full coverage
- `critique_loops/assumption_testing.md` — once assumption gaps are identified, use assumption testing to evaluate their validity and sensitivity
- `frameworks/steelmanning.md` — after identifying perspective gaps, steel-manning missing stakeholder views generates substantive content to fill them
- `critique_loops/pre_mortem.md` — pre-mortem and blind spot analysis are complementary; pre-mortem projects forward failures while blind spot analysis audits current completeness
