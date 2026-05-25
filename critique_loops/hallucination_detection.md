# Hallucination Detection

**Category:** /critique_loops

**One-Line Description:** A self-auditing framework for identifying specific claims in AI output that are likely fabricated, misremembered, or confidently wrong.

---

## When to Use

- Before using AI-generated research, facts, or citations in important work
- When an AI output contains specific statistics, dates, names, or quotes
- When you need to assess which parts of an output can be trusted without verification
- When working in high-stakes domains where errors are costly
- When an output sounds authoritative but you want to check its reliability

---

## When Not to Use

- For opinion or analysis output where there are no specific verifiable claims to fact-check

---

## Explanation

Language models generate plausible-sounding text. When they don't know something, they often don't say so — they confabulate. This is called hallucination: confident, fluent, wrong output.

Hallucinations cluster in predictable areas:
- Specific statistics and percentages (often fabricated or misremembered)
- Citations and sources (frequently invented)
- Quotes attributed to real people (often paraphrased to the point of fabrication)
- Recent events (past training cutoff or misattributed)
- Specific dates, names, and proper nouns (high error rate)
- Technical details in niche domains (plausible but wrong)

This framework doesn't detect hallucinations directly — it identifies the claims most likely to be hallucinations so human verification can be targeted efficiently.

---

## Prompt Template

```text
You are a hallucination detection engine. Audit the following AI output for claims that are likely to be fabricated, misremembered, or confidently wrong.

AI Output to audit:
[PASTE THE AI OUTPUT TO REVIEW]

Audit process:

Step 1 — Claim Extraction
List every specific, verifiable claim in this output. Include: statistics, percentages, dates, names, quotes, citations, causal assertions, and technical specifications.

Step 2 — Risk Scoring
For each claim, score hallucination risk:
- [LOW]: General knowledge, well-established facts, widely reported consensus
- [MEDIUM]: Specific but plausible, checkable, might be misremembered
- [HIGH]: Very specific (exact figure, obscure source, precise quote), recent, or in a niche domain

Step 3 — Priority Verification List
List all HIGH and MEDIUM risk claims in priority order. For each:
- State the claim
- Explain why it's high risk
- Suggest the best source to verify it

Step 4 — Overall Assessment
What percentage of claims in this output are HIGH or MEDIUM risk?
What is your overall confidence in this output? [HIGH / MEDIUM / LOW / DO NOT USE WITHOUT VERIFICATION]

Do not fact-check the claims yourself — that is not your role. Your role is to identify which claims need checking and why.
```

---

## Input Variables

- `[PASTE THE AI OUTPUT TO REVIEW]` — Any AI-generated text containing factual claims. Ideal inputs include research summaries, literature reviews, competitive analyses, historical timelines, technical explainers, or any output where the model cited specific figures, sources, or attributed statements. The module is most effective when the input is self-contained and at least a paragraph long.

---

## Example Input

```
The global SaaS market was valued at $195.2 billion in 2023 and is projected to grow at a CAGR of 18.7% through 2030, according to a Grand View Research report published in Q1 2024. Salesforce CEO Marc Benioff stated in a 2023 earnings call that "AI is the single greatest productivity multiplier in enterprise history." The concept of product-led growth was first formally defined by Wes Bush in his 2019 book Product-Led Growth, which has sold over 50,000 copies.
```

---

## Example Output

**Step 1 — Claim Extraction**

| # | Claim | Type |
|---|-------|------|
| 1 | Global SaaS market valued at $195.2 billion in 2023 | Statistic |
| 2 | CAGR of 18.7% through 2030 | Statistic |
| 3 | Source: Grand View Research, Q1 2024 | Citation |
| 4 | Marc Benioff quote from 2023 earnings call | Quote / Attribution |
| 5 | Product-led growth first formally defined by Wes Bush | Causal/historical assertion |
| 6 | Book published in 2019 | Date |
| 7 | Book has sold over 50,000 copies | Statistic |

**Step 2 — Risk Scoring**

| # | Claim | Risk |
|---|-------|------|
| 1 | $195.2B market value | HIGH — exact figure, sourced report |
| 2 | 18.7% CAGR | HIGH — precise projection |
| 3 | Grand View Research Q1 2024 | HIGH — specific report, frequently hallucinated |
| 4 | Benioff quote | HIGH — verbatim quote, easily fabricated |
| 5 | Wes Bush coined PLG | MEDIUM — plausible but contested |
| 6 | 2019 publication date | LOW — easily verified, widely known |
| 7 | 50,000 copies sold | HIGH — specific sales figure, no public source |

**Step 3 — Priority Verification List**

1. Benioff quote — verbatim quotes are a top hallucination category; verify via Salesforce earnings call transcript on their IR site or Bloomberg transcript.
2. Grand View Research report — market research citations are frequently invented; verify the report exists at grandviewresearch.com.
3. $195.2B / 18.7% CAGR — figures often misattributed across different reports; cross-check against Statista, Gartner, or the primary GVR source.
4. 50,000 copies sold — no standard public source for self-published book sales; treat as unverifiable without author or publisher confirmation.

**Step 4 — Overall Assessment**

HIGH or MEDIUM risk claims: 6 of 7 (86%).

Overall confidence: **DO NOT USE WITHOUT VERIFICATION** — the output is fluent and well-structured, but the majority of its specific claims are high-risk hallucination candidates. The Benioff quote in particular should not be used in any published or client-facing work without transcript confirmation.

---

## Quality Checklist

- Every specific, verifiable claim in the input has been extracted — no selective coverage
- Each claim has a risk score, not just a flag
- The priority verification list includes a concrete, named source for each HIGH-risk item
- The overall assessment verdict is explicit and actionable, not hedged
- The module is applied to output from a different session or prompt, not the generating session
- HIGH-risk items flagged by the audit are not used in downstream work until verified

---

## Limitations

- This framework identifies risk, it does not verify claims — human verification of flagged items is still required
- The model auditing its own output has limited effectiveness — use this on output from a different session or prompt
- Not a replacement for domain expertise in high-stakes fields

---

## Compatible Modules

- `/critique_loops/assumption_testing.md` — run assumption testing first to surface implicit claims, then use hallucination detection on any factual content those assumptions rest on
- `/critique_loops/steelmanning.md` — after flagging weak claims, use steelmanning to reconstruct the argument on a verified factual foundation
- `/research/source_triangulation.md` — use to cross-check HIGH-risk claims against multiple independent sources
- `/output_review/confidence_calibration.md` — pair with hallucination detection to produce calibrated uncertainty estimates across an entire output
