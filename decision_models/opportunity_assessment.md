# Opportunity Assessment

**Category:** /decision_models

**One-Line Description:** Evaluate whether a potential opportunity is worth pursuing by analyzing signal strength, strategic alignment, asymmetry, and cost of inaction.

---

## When to Use

- When a new opportunity appears and you need to decide quickly whether to pursue it
- When you have more opportunities than capacity and need to filter
- When evaluating a business development, partnership, or investment opportunity
- When a founder is deciding between pivoting and staying the course
- When you want to avoid both FOMO-driven and fear-driven decisions

---

## When Not to Use

- When you already have a backlog of validated opportunities that need ordering — use `prioritization_engine.md` instead, which is designed for ranking known options rather than qualifying new ones
- When the opportunity is clearly trivial or the cost to explore is near-zero — skip the framework and just try it
- For decisions that require deep technical or financial diligence before any qualitative assessment can be meaningful (e.g., M&A, major capital allocation) — use this as a pre-filter only, not a replacement for structured diligence
- When the opportunity is already fully committed and irreversible — retrospective justification is not assessment; use a post-mortem framework instead

---

## Explanation

Opportunity assessment is distinct from prioritization (comparing known options) and risk analysis (evaluating downside). It answers a different question: "Is this thing actually a real opportunity, or does it just feel like one?"

Good opportunities have several shared characteristics:
- **Asymmetry:** potential upside significantly outweighs downside and cost to explore
- **Timing advantage:** there is a window that will close — being early matters
- **Unfair access:** you have a reason to capture this that others don't
- **Strategic alignment:** pursuing it takes you toward your goal, not sideways
- **Reversibility:** the decision can be undone if wrong

The framework also evaluates the cost of *not* pursuing — which is frequently underweighted. Missing a good opportunity is a loss, not a neutral outcome.

---

## Prompt Template

```text
You are an opportunity assessment engine.

Opportunity: [DESCRIBE THE OPPORTUNITY IN 2–4 SENTENCES]
Your context: [WHO YOU ARE, WHAT YOUR GOALS ARE, WHAT RESOURCES YOU HAVE]

Evaluate across each dimension:

1. Asymmetry
   - If this works: what is the realistic upside?
   - If this fails: what is the realistic cost (time, money, reputation)?
   - Is the upside/downside ratio attractive? (>3:1 is generally worthwhile)

2. Timing
   - Is there a window here? When does it close?
   - What happens if you wait 3 months? 12 months?

3. Unfair Advantage
   - Why are you better positioned to capture this than someone else?
   - If the answer is "I'm not," that's important information.

4. Strategic Alignment
   - Does this move you toward your core goal, or does it pull you sideways?
   - Rate: [CORE / COMPLEMENTARY / DISTRACTION]

5. Reversibility
   - If you pursue this and it's wrong, can you exit cleanly?
   - What is the true sunk cost risk?

6. Cost of Inaction
   - What specifically do you miss by not pursuing this?
   - Is this opportunity recurring or singular?

Verdict: [PURSUE NOW / PURSUE CONDITIONALLY / MONITOR / PASS]
One-sentence reasoning:
The single most important unanswered question before deciding:
```

---

## Input Variables

| Variable | Description | Example |
|---|---|---|
| `[DESCRIBE THE OPPORTUNITY IN 2–4 SENTENCES]` | A clear, specific description of what the opportunity is — not just a label | "A Fortune 500 logistics company has approached us about a paid pilot for our route-optimization module. They have a Q2 budget cycle closing in 6 weeks and want a 90-day engagement." |
| `[WHO YOU ARE, WHAT YOUR GOALS ARE, WHAT RESOURCES YOU HAVE]` | Your position, strategic objectives, and constraints that determine whether this is a fit | "Early-stage B2B SaaS startup, 8 months of runway, core goal is 10 design partners before Series A, 2 engineers available for custom integration work" |

---

## Example Input

**Opportunity:** A well-known B2B newsletter with 45,000 subscribers in our target market has offered a sponsored feature slot for next month at $2,800. They've offered a 30-day exclusivity window before opening it to competitors. Our product solves a problem their audience talks about frequently.

**Your context:** Early-stage SaaS startup targeting operations managers at mid-market companies. Current monthly spend on paid acquisition is $1,200 with a $38 CAC. We have budget headroom this quarter. Primary goal is reaching 200 active trials before end of Q3.

---

## Example Output

**1. Asymmetry**
- Upside: 45,000 targeted impressions; if 0.5% click and 20% convert to trial, that's ~45 trials at a CAC of ~$62 — within acceptable range. Brand association with a trusted voice has compounding value.
- Downside: $2,800 spend + ~4 hours of creative time. No meaningful reputation risk if ad underperforms.
- Ratio: Potential 45 trials vs. $2,800 cost. Attractive if conversion holds; even at half the estimate, the CAC is defensible.

**2. Timing**
- Window closes in 30 days before the slot opens to competitors, including at least two direct rivals.
- Waiting 3 months: slot will have been taken; opportunity is singular, not recurring.

**3. Unfair Advantage**
- Our product is a direct solution to the pain point the newsletter's editorial covers most. A competitor without that fit would produce a weaker ad and lower conversion — we have content-market fit advantage.

**4. Strategic Alignment**
- Rating: **CORE** — reaches exactly the operations manager persona we're targeting, at the volume needed to materially move the trial counter toward Q3 goal.

**5. Reversibility**
- Sponsorship is a sunk cost once paid, but the downside is bounded at $2,800. No contractual obligations beyond the single placement. Clean exit if metrics disappoint.

**6. Cost of Inaction**
- Missing ~45 trials this quarter (based on estimates). Singular opportunity — competitor takes the slot. Newsletter audience becomes associated with a rival brand for at least one quarter.

**Verdict: PURSUE NOW**

**One-sentence reasoning:** The asymmetry is favorable, the window is real and closing, we have a specific content-fit advantage, and the cost of inaction includes handing the placement to a direct competitor.

**Most important unanswered question:** What is the newsletter's historical click-through rate for sponsored placements in the ops/logistics category — does their audience actually engage with sponsored content or scroll past it?

---

## Quality Checklist

- [ ] Asymmetry ratio is stated explicitly (upside estimate / downside estimate) — not left as a vague impression
- [ ] Timing section identifies a specific window closing date or a concrete "what changes if you wait" consequence
- [ ] Unfair advantage is named honestly — if there is none, that finding is recorded, not omitted
- [ ] Strategic alignment verdict is one of the three explicit ratings (CORE / COMPLEMENTARY / DISTRACTION), not paraphrased
- [ ] Cost of inaction is treated as a real loss, not a neutral non-event
- [ ] Verdict and single most-important question are both present and specific

---

## Limitations

- Best used for significant decisions, not routine choices
- Asymmetry estimates are often optimistically biased — apply a 0.5× discount to upside estimates
- Does not replace deep diligence for high-stakes, irreversible decisions

---

## Compatible Modules

- `risk_analysis.md` (/decision_models) — Use after a PURSUE NOW or PURSUE CONDITIONALLY verdict to stress-test the downside before committing resources
- `prioritization_engine.md` (/decision_models) — Use when opportunity_assessment has qualified multiple opportunities and you need to rank them against each other given limited capacity
- `inversion.md` (/thinking_patterns) — Run alongside to generate reasons the opportunity is *not* what it appears; counters optimism bias in the asymmetry and advantage sections
- `decision_matrix.md` (/decision_models) — Use when a PURSUE CONDITIONALLY verdict leaves open multiple execution paths that need structured comparison
