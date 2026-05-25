# Assumption Testing

**Category:** /critique_loops

**One-Line Description:** Systematically surface and stress-test every hidden assumption in a plan, argument, or output before acting on it.

---

## When to Use

- Before committing to a plan that hasn't been challenged
- When reviewing an AI-generated output for reliability
- When a team is treating an assumption as a fact
- When a previous decision failed because an assumption didn't hold
- Before a major pitch, launch, or investment

---

## When Not to Use

- For fluid creative work where examining assumptions kills generative momentum — apply after, not during

---

## Explanation

Every plan, argument, and AI output rests on assumptions — and most of them are invisible. Assumption testing is the practice of making those assumptions explicit and then evaluating whether they're actually true.

The cognitive trap this addresses is assumption-as-fact creep: the process by which a convenient assumption gradually gets treated as established truth through repetition and non-challenge. By the time the assumption is discovered to be wrong, significant resources have been committed.

Assumptions come in layers:
- **Explicit assumptions:** stated in the plan, often as caveats
- **Implicit assumptions:** unstated, baked into the structure
- **Meta-assumptions:** the beliefs about how the world works that frame the entire analysis

The most dangerous assumptions are the implicit and meta layers — because no one thought to challenge them.

---

## Prompt Template

```text
You are an assumption testing engine. Your job is to find every assumption — stated and unstated — and evaluate each one.

Input to test: [PASTE THE PLAN, ARGUMENT, CLAIM, OR OUTPUT]

Step 1 — Explicit Assumptions
List all assumptions that are openly stated in the input.

Step 2 — Implicit Assumptions
List all assumptions that are not stated but must be true for the input to hold. Think carefully — these are the dangerous ones.

Step 3 — Meta-Assumptions
What beliefs about how the world works, human behavior, or market dynamics underlie this entire analysis?

Step 4 — Stress Testing
For each assumption across all three layers:
- Is this assumption: [VERIFIED] [PLAUSIBLE BUT UNVERIFIED] [QUESTIONABLE] [LIKELY WRONG]?
- What is the evidence for or against it?
- What happens to the overall argument if this assumption is wrong?

Step 5 — Vulnerability Report
Rank the top 3 most dangerous assumptions — the ones whose failure would most damage the overall position. For each, describe what would need to be done to verify or falsify it.

Output format: structured table for Steps 1–3, narrative for Steps 4–5.
```

---

## Input Variables

- `[PASTE THE PLAN, ARGUMENT, CLAIM, OR OUTPUT]` — The text to be audited. Can be a business plan, strategic memo, AI-generated analysis, project proposal, or any structured argument. Works best when the input is at least a paragraph in length and contains actionable claims or decisions.

---

## Example Input

```
We're launching a B2B SaaS product targeting mid-market companies (200–500 employees). Our go-to-market assumes that VP-level buyers have budget authority up to $50k annually without board approval, that our 14-day free trial will convert at 8%, and that word-of-mouth will drive 30% of new leads by month 9. We project profitability by Q3 of year two.
```

---

## Example Output

**Step 1 — Explicit Assumptions (table)**

| # | Assumption | Source |
|---|------------|--------|
| 1 | VP-level buyers have $50k annual budget authority without board approval | Stated |
| 2 | 14-day free trial will convert at 8% | Stated |
| 3 | Word-of-mouth will drive 30% of new leads by month 9 | Stated |
| 4 | Profitability achieved by Q3 of year two | Stated |

**Step 2 — Implicit Assumptions (table)**

| # | Assumption |
|---|------------|
| 1 | Mid-market companies actively experience the pain this product solves |
| 2 | A 14-day trial is long enough to demonstrate product value |
| 3 | The sales cycle is short enough to generate the projected conversion rate |
| 4 | The team has the capacity to support word-of-mouth growth infrastructure |

**Step 3 — Meta-Assumptions (table)**

| # | Assumption |
|---|------------|
| 1 | Mid-market budget authority structures resemble enterprise norms |
| 2 | B2B SaaS word-of-mouth operates on similar timelines to B2C |
| 3 | The economic environment remains stable enough for discretionary SaaS spend |

**Steps 4–5 — Stress Testing and Vulnerability Report**

The most dangerous assumption is the 8% free trial conversion rate. Industry benchmarks for B2B SaaS trials typically range from 2–5%. If conversion is 3%, the revenue model underpinning Q3 profitability collapses. Verification requires A/B testing or comparable cohort data from similar products.

The second most dangerous is VP budget authority at $50k. In practice, many mid-market companies require procurement or CFO sign-off above $25k. A misread here extends the average sales cycle by 4–8 weeks, disrupting all downstream projections.

Third: the 30% word-of-mouth target has no stated mechanism. This assumption should be treated as aspirational until a referral or champion program is designed and piloted.

---

## Quality Checklist

- All three assumption layers (explicit, implicit, meta) are represented in the output
- Each assumption is assigned a verification status, not left as open-ended
- The vulnerability report names concrete failure modes, not vague risks
- At least one verification or falsification action is recommended per top-ranked assumption
- The prompt is applied to the final version of the input, not a draft or summary
- A human reviewer with domain knowledge has reviewed the meta-assumption layer

---

## Limitations

- Testing every assumption is time-intensive — use Step 4 triage to focus on high-risk assumptions
- Models can miss deeply embedded meta-assumptions — use human review for high-stakes decisions
- Verification recommendations are only useful if someone is assigned to act on them

---

## Compatible Modules

- `/critique_loops/hallucination_detection.md` — run after assumption testing to audit any factual claims surfaced during the process
- `/critique_loops/steelmanning.md` — pair with assumption testing to build the strongest version of an argument before stress-testing it
- `/reasoning/pre_mortem.md` — use pre-mortem analysis to extend the vulnerability report into full failure scenario planning
- `/decision_support/scenario_planning.md` — feed the top-ranked vulnerable assumptions directly into scenario branches
