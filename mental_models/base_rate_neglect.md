# Base Rate Neglect

**Category:** /mental_models

**One-Line Description:** Anchor judgments in the reference class first — specific case information should adjust the base rate, not replace it.

---

## When to Use

- When evaluating a forecast or prediction that rests heavily on a specific narrative about why this case is different
- When a compelling story about a particular situation is being used to argue against what the prior data shows
- When assessing the likelihood that a startup, product, or initiative will succeed
- When a hiring or promotion decision is being argued primarily on individual merit and the base rate of similar candidates is not in the room
- When judging whether an AI output or confident-sounding claim is likely to be correct

---

## When Not to Use

- When no meaningful reference class exists — a genuinely unprecedented situation with zero analogous cases cannot be anchored to a prior, and forcing one imports false precision
- When over-reliance on base rates suppresses recognition of genuine outliers — some cases really are structurally different, and a base rate applied mechanically can become a ceiling rather than a calibration
- When the base rate is itself based on stale, biased, or unrepresentative data — anchoring to a bad prior is worse than anchoring to none, because it gives the error a numerical costume

---

## Explanation

In 1973, Daniel Kahneman and Amos Tversky published a study in which participants were given a brief personality sketch of a man named Steve — shy, withdrawn, helpful, detail-oriented, with a deep interest in order and structure — and asked whether he was more likely to be a librarian or a farmer. Most said librarian. But the United States has roughly twenty farmers for every librarian. The base rate alone makes farmer the far more probable answer. Participants did not ignore the base rate because they were unintelligent. They ignored it because the personality description felt diagnostic. The vivid, specific narrative about Steve displaced the abstract statistical background.

This is base rate neglect: the systematic tendency to underweight prior probabilities — the frequency of an outcome across a reference class of similar cases — and overweight specific, individuating information when making a judgment.

The mechanism Kahneman and Tversky identified is the representativeness heuristic. We judge the probability that something belongs to a category by how much it resembles our prototype of that category. Steve resembles a librarian prototype, so we assign him to that category. The problem is that resemblance is not the same as probability. Probability depends on both the resemblance and the relative frequency — how common that category is in the first place. When the prior is low, even strong resemblance may not be enough to make membership probable.

The Bayesian correction is mechanical but clarifying. Bayes' theorem states that the posterior probability P(H|E) — the probability of hypothesis H given evidence E — depends on the prior P(H). Specific evidence cannot be evaluated in isolation; it must be weighed against a prior. Evidence that is ten times more likely under one hypothesis than another updates the prior by a factor of ten. To overcome a base rate of 5%, evidence must be very strong. To overcome a base rate of 0.5%, it must be far stronger still. The vivid narrative rarely does the work people assume it does.

In practice, base rate neglect shows up wherever specific stories compete with aggregate statistics. Founders believe their startup will succeed because their situation feels different from the statistics — and the statistics on early-stage startups are unambiguous. Investors over-index on a great founding team and under-index on the base rate of outcomes in markets with structural barriers. Product managers forecast adoption curves based on user interviews rather than the base rate of products that achieved comparable adoption in comparable markets. AI users accept a confident-sounding output without asking what the base rate of such outputs being accurate actually is.

The corrective is not to ignore specific information. It is to treat specific information as an update to the prior, not a replacement for it. State the base rate first. Then ask how much the specific evidence should move it. The answer is almost always: less than the narrative suggests.

---

## Prompt Template

```text
You are a base rate correction engine. Your job is to prevent specific narrative evidence from replacing the prior probability, and instead use it to update a well-anchored base rate.

Claim or forecast to evaluate: [CLAIM]

Step 1 — Reference class identification
What category of similar cases does [CLAIM] belong to? Define the reference class precisely: what counts as "a case like this," and what counts as the outcome in question. Name the reference class explicitly. If multiple plausible reference classes exist, list them and note which is most appropriate and why.

Step 2 — Base rate lookup
What is the historical base rate for the outcome in question across that reference class? Express it as a percentage or ratio. State the source or basis for this estimate and note how much variance exists within the reference class (e.g., "30–40% on average, but 10–15% in the segment most similar to this case").

Step 3 — Specific evidence inventory
What specific information about [CLAIM] would legitimately update the base rate? List each piece of evidence separately. For each, assess:
- Direction of update: does this push the probability up or down from the base rate?
- Magnitude: by roughly how much? (small = <5 percentage points, medium = 5–15, large = 15+)
- Reliability: is this evidence itself subject to selection bias, motivated reasoning, or misinterpretation?

Step 4 — Calibrated estimate
Combine the base rate from Step 2 with the net updates from Step 3. Produce a calibrated probability estimate. Show the arithmetic: start with the base rate, apply each update in sequence, and arrive at a final number. Do not let any single piece of specific narrative evidence move the estimate by more than it deserves given the base rate's evidential weight.

Step 5 — Residual narrative check
State in one sentence the specific claim or story that is most likely causing the prior to be underweighted in this case. Then state what the base rate would need to be, and the specific evidence would need to show, for that narrative to be justified at the level of confidence currently being expressed.
```

---

## Input Variables

- `[CLAIM]` — The specific forecast, prediction, or probability judgment to evaluate. Should be falsifiable and ideally time-bounded (e.g., "this seed-stage SaaS startup will reach $1M ARR within 18 months"). The more specific the claim, the more precisely the reference class can be defined and the base rate anchored.

---

## Example Input

```
Claim: "Our seed-stage SaaS startup will reach $1M ARR within 18 months. We have strong early customer traction, a differentiated product, and an experienced founding team."
```

---

## Example Output

**Reference class:** Seed-stage B2B SaaS startups that have raised an initial round and are targeting $1M ARR within 18 months of seed close. Narrowing further: companies with 3–10 early paying customers at time of seed, targeting SMB or mid-market.

**Base rate:** Approximately 10–15% of seed-stage B2B SaaS companies reach $1M ARR within 18 months of seed funding. The broader reference class (all seed-stage SaaS companies that attempt $1M ARR) is closer to 10%. Companies with strong early traction (defined as 5+ paying customers pre-seed) are in the upper band, around 15–20%. Starting estimate: 15%.

**Specific evidence inventory:**

- "Strong early customer traction" — Direction: up. Magnitude: small-to-medium (+5%). Reliability: moderate. "Strong traction" is self-reported and subject to founder optimism bias; without knowing churn, expansion revenue, and customer concentration, this is difficult to weight heavily.
- "Differentiated product" — Direction: up. Magnitude: small (+2%). Reliability: low. Differentiation is consistently over-claimed at seed stage; it requires market validation, not founder belief.
- "Experienced founding team" — Direction: up. Magnitude: small (+3%). Reliability: moderate. Prior operator experience does improve outcomes at the margin, but the base rate for even experienced founding teams reaching $1M ARR in 18 months is well under 30%.

**Calibrated estimate:** 15% (base) + 5% + 2% + 3% = approximately 25%. Adjusting for the reliability discount on "differentiated product" and self-reported traction: final estimate 20–22%.

**Residual narrative check:** The specific claim most likely causing the prior to be underweighted is "our situation is different because of our team and early traction." For this narrative to justify confidence above 50%, the reference class base rate would need to be substantially higher than it is, or the specific evidence would need to include third-party-validated retention data, a clear non-linear sales motion, and documented absence of the common failure modes (churn, CAC creep, single-customer concentration) that eliminate most companies in this cohort.

---

## Quality Checklist

- [ ] A specific reference class is named — not "similar companies" but a defined population with identifiable characteristics
- [ ] The base rate is expressed numerically and sourced, even if the source is an informed estimate with explicit uncertainty
- [ ] Specific narrative evidence is listed as individual items and evaluated for direction, magnitude, and reliability separately
- [ ] The final estimate starts from the base rate and shows additive updates — it does not replace the prior with the narrative
- [ ] The residual narrative check names the specific story being used to override the prior
- [ ] No single piece of qualitative evidence moves the estimate by more than is warranted given the prior's weight

---

## Limitations

- Reference class selection is judgment-heavy and consequential. Choosing a broad class (all startups) versus a narrow class (seed-stage B2B SaaS with strong early traction) can shift the base rate substantially. There is no algorithm for the right level of granularity; it requires domain knowledge and explicit acknowledgment of the choice.
- Base rates often have wide variance hidden within them. A base rate of 15% is an average across a distribution that may range from 5% to 40% depending on subsegment. Treating the mean as a precise anchor ignores the real uncertainty in the prior itself.
- Not all populations have reliable historical data. For newer categories — AI-native products, novel market structures, recent regulatory environments — the historical reference class may be thin, recent, or fundamentally discontinuous with past data. In these cases, the base rate is weaker evidence, and this should be stated explicitly rather than suppressed.
- The correction can be misapplied in the opposite direction. Forcing a base rate onto a case that is genuinely structurally different from the reference class is not Bayesian reasoning — it is a different kind of error. The check is whether the specific evidence is being evaluated honestly, not whether the base rate always wins.
- Availability of base rates varies by domain. Startup failure rates are well-documented; base rates for niche hiring decisions or novel product categories may require constructing an estimate from imperfect analogues. The effort of finding the reference class is part of the discipline, not an optional step.

---

## Compatible Modules

- `frameworks/probabilistic_reasoning.md` — the formal counterpart to this module; provides the Bayesian update mechanics and calibration discipline that base rate correction depends on; use together when the estimate needs to be explicit and numeric
- `analysis_modes/investor_mode.md` — the domain where base rates are most rigorously applied; investor mode should routinely invoke base rate correction before evaluating the specific thesis of any opportunity
- `decision_models/startup_idea_scoring.md` — pairs directly; idea scoring should anchor to the base rate of similar ideas succeeding before evaluating the specific differentiators of the case at hand
- `critique_loops/hallucination_detection.md` — a related discipline of explicit uncertainty; hallucination detection asks "what is the base rate of this type of claim being accurate?" before accepting a confident output — the same prior-first logic applied to AI outputs rather than business forecasts
