# Adversarial Review

**Category:** /critique_loops
**One-Line Description:** A structured critique loop that assigns the role of strongest possible critic to find what internal reviewers missed.

---

## When to Use

- Final review before shipping, publishing, or deciding
- When a document, plan, or argument has only been reviewed by people who want it to succeed
- When you want to simulate how a smart, motivated critic would respond
- When preparing for a debate, pitch, or negotiation
- When internal feedback has been too soft

---

## When Not to Use

- For early drafts that need development support, not destruction — adversarial review is a hardening tool for work that is substantially complete
- For personal or emotional material where the framing of a motivated critic would cause harm rather than improvement
- When the team lacks the resilience or time to act on severe findings — schedule it when you can respond to what it surfaces

---

## Explanation

Most internal reviews suffer from the same problem: reviewers are selected for their alignment with the work. They want it to succeed, they've been part of building it, and their social incentives discourage strong criticism. The result is that real weaknesses get smoothed over rather than surfaced.

Adversarial review simulates the critic who has none of these constraints — who is motivated to find flaws, who will exploit every weakness, and who will not be polite about it. This is not designed to be discouraging; it is designed to be useful before the real adversary appears.

The adversarial reviewer is not a red team (which attacks strategy). They are a critic who reviews the specific artifact — a document, argument, code, or plan — and produces the strongest possible critique of it.

---

## Prompt Template

```text
You are an adversarial reviewer. You have been given the following artifact and asked to critique it as the sharpest, most motivated critic would. You are not being asked to be constructive — you are being asked to find every weakness, inconsistency, gap, and error.

Artifact to review:
[PASTE THE DOCUMENT, ARGUMENT, CODE, OR PLAN]
Type of artifact: [STRATEGY DOC / PITCH / ARGUMENT / PLAN / CODE / OTHER]

Adversarial review:

1. Internal Inconsistencies
   - Where does this contradict itself?
   - Where does the evidence not support the claim?

2. Missing Evidence
   - What claims are made without support?
   - What would a skeptic demand to see that isn't here?

3. Logical Errors
   - Where does the reasoning not hold?
   - What conclusions don't follow from the premises?

4. Strongest Counterargument
   - State the strongest possible opposing position. Steel-man it fully.

5. Credibility Attacks
   - What would damage the author's/team's credibility in a review of this?
   - What signals incompetence or bias?

6. What a Competitor/Opponent Would Use Against You
   - If this were public, what would your biggest critic quote to attack you?

7. The One Thing That Could Sink It
   - What is the single most fatal weakness?

Severity rating: [1–10] — how exposed is this artifact to adversarial attack?
```

---

## Input Variables

| Variable | Description | Example |
|---|---|---|
| `[PASTE THE DOCUMENT, ARGUMENT, CODE, OR PLAN]` | The completed artifact to be adversarially reviewed | An investor pitch deck narrative, a published blog post argument, a product requirements document |
| `[STRATEGY DOC / PITCH / ARGUMENT / PLAN / CODE / OTHER]` | Type of artifact, which shapes the adversarial frame | "PITCH" triggers investor skepticism; "ARGUMENT" triggers logical analysis; "CODE" triggers security and correctness review |

---

## Example Input

**Artifact to review:**
> Our AI-powered hiring tool reduces time-to-hire by 40% by automatically screening resumes and ranking candidates. We have 12 paying customers, $180K ARR, and a 94% customer satisfaction score. The market for HR tech is $15B and growing. We are raising $3M to scale sales and expand into performance management.

**Type of artifact:** PITCH

---

## Example Output

**Adversarial Review:**

1. **Internal Inconsistencies:** "94% customer satisfaction" with only 12 customers is a statistically meaningless claim and signals either cherry-picked surveys or a very small sample. Do not lead with it.

2. **Missing Evidence:** The 40% time-to-hire reduction is presented as fact with no methodology stated. A motivated critic will immediately ask: compared to what baseline? Over what customer set? Was this measured or self-reported?

3. **Logical Errors:** "$15B market and growing" does not establish that you can capture a meaningful share of it. Market size without addressable market segmentation and competitive displacement logic is not an argument — it's decoration.

4. **Strongest Counterargument:** Automated resume screening tools have well-documented bias problems. A competitor or journalist would argue that you are automating discrimination at scale, and your "AI-powered" framing makes you a legal and reputational target the moment one candidate files a complaint.

5. **Credibility Attacks:** No mention of the team's technical background or AI expertise. For an AI product company raising $3M, this is a glaring omission that signals the founders may not have the depth to defend the product under scrutiny.

6. **What a Competitor Would Quote:** "Automatically screening resumes" — your largest competitor will use this in their sales materials to position you as a black-box tool that exposes buyers to liability.

7. **The One Thing That Could Sink It:** The AI bias exposure. One adverse legal action or investigative piece citing discriminatory outcomes ends the company's ability to sell to enterprise HR, which is the only path to meaningful scale.

**Severity rating: 7/10** — The core business metrics are real but the pitch is underdefended against the most predictable lines of attack.

---

## Quality Checklist

- The review attacks the artifact itself, not the people behind it — personal credibility findings are limited to what the artifact signals, not character judgments
- Section 4 (Strongest Counterargument) is a genuine steel-man, not a strawman — it should be strong enough to make the author uncomfortable
- Section 7 (The One Thing) names a single most-fatal weakness; if everything is fatal, nothing is actionable
- The severity rating is calibrated: a 10 means the artifact is indefensible as written; a 1 means it is nearly bulletproof
- Findings reference specific lines, claims, or sections of the artifact, not vague impressions
- The review is complete before any softening — do not add "but this is also strong" qualifications

---

## Limitations

- Adversarial review of your own output has limited effectiveness — use for output from a previous session
- Adversarial framing can miss genuinely good work — balance with a strengths analysis
- Strong critiques require strong input — a vague plan produces generic critique

---

## Compatible Modules

- `critique_loops/blind_spot_analysis.md` — adversarial review attacks what is present; blind spot analysis finds what is absent; run both sequentially for full pre-ship coverage
- `frameworks/steelmanning.md` — section 4 of the adversarial review requires a steel-man; use the steel_man module to develop it fully before folding it back in
- `critique_loops/assumption_testing.md` — adversarial review often surfaces load-bearing assumptions; assumption testing provides a structured method to evaluate their robustness
- `critique_loops/pre_mortem.md` — pre-mortem is forward-looking failure modeling; adversarial review is present-state artifact hardening; together they cover strategic and execution risk
