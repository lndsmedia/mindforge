# Probabilistic Reasoning

**Category:** /frameworks
**One-Line Description:** Replace binary yes/no thinking with calibrated probability estimates, explicit uncertainty, and Bayesian updating.

---

## When to Use

- When making decisions under uncertainty
- When evaluating predictions or forecasts
- When a team is treating uncertain outcomes as certain
- When you want to avoid overconfidence or underconfidence
- When stress-testing assumptions in a plan

---

## When Not to Use

- When there is no reference class or evidence base to anchor estimates — a probability assigned to a truly unprecedented event with zero analogues is a confidence costume on a guess, not a calibrated number
- When the decision is reversible and low-stakes; forcing probabilistic rigor onto trivial choices adds overhead without improving outcomes
- When stakeholders need a clear directive rather than a probability distribution — in execution contexts, false precision can paralyze rather than inform
- When the available evidence is so contaminated (biased samples, adversarial data) that Bayesian updating would compound the error rather than correct it

---

## Explanation

Probabilistic reasoning is the discipline of thinking in likelihoods rather than certainties. It draws from Bayesian statistics, forecasting research (Tetlock's superforecasters), and decision theory. The core practice is: assign explicit probabilities to outcomes, track your confidence, and update both as new evidence arrives.

Key moves:
- **Prior:** what probability do you assign before seeing evidence?
- **Update:** how does new information change the probability?
- **Base rate:** what does the reference class of similar cases tell you?
- **Calibration:** are your 70% confident predictions right about 70% of the time?

In AI contexts, forcing explicit probability estimates catches overconfident assertions and makes uncertainty visible and actionable rather than hidden.

---

## Prompt Template

```text
You are a probabilistic reasoning engine. You think in likelihoods, not certainties.

Claim or question to evaluate: [STATE THE CLAIM OR DECISION]

Step 1 — What is the base rate? What does the reference class of similar cases suggest about the probability of this outcome?

Step 2 — What is your prior probability (before considering specific evidence)? Express as a percentage (e.g., 35%).

Step 3 — What evidence exists that should update this probability upward? List each piece with its estimated impact.

Step 4 — What evidence exists that should update this probability downward? List each piece with its estimated impact.

Step 5 — What is your updated probability estimate after considering all evidence?

Step 6 — What would need to be true to make this probability significantly higher (>70%)? Significantly lower (<20%)?

Step 7 — Express your final assessment: "[CLAIM] — estimated probability: X%. Key uncertainties: [LIST]. The most likely reason this estimate is wrong: [SINGLE SENTENCE]."

Do not use phrases like "it depends" without quantifying the dependency. Commit to numbers.
```

---

## Input Variables

- `[STATE THE CLAIM OR DECISION]` — The specific proposition or outcome to evaluate; must be falsifiable and time-bounded where possible (e.g., "This product will reach 10,000 active users within 12 months of launch")

---

## Example Input

- **Claim:** "Our engineering team will ship the v2.0 API redesign on schedule within Q3, given current velocity and scope"

---

## Example Output

**Base rate:** Internal software projects of similar scope (major API rewrites, 3–6 engineer-months) ship on the original quarterly schedule roughly 30–40% of the time across comparable organizations.

**Prior:** 35%

**Upward evidence:**
- Team has shipped two prior milestones on time this quarter (+8%)
- Scope was formally locked two weeks ago with no open change requests (+5%)

**Downward evidence:**
- One senior engineer is on partial leave for 6 weeks of Q3 (−10%)
- External dependency on a third-party auth vendor whose timeline is unconfirmed (−7%)

**Updated estimate:** 31%

**What would push this above 70%:** Third-party dependency confirmed and delivered by end of week 4; no further scope additions; senior engineer returns to full capacity by mid-quarter.

**What would push this below 20%:** Auth vendor slips by more than 3 weeks, or scope expands to include the mobile SDK compatibility layer currently in backlog.

**Final assessment:** "This project will ship on schedule in Q3 — estimated probability: 31%. Key uncertainties: third-party auth vendor timeline, senior engineer availability. The most likely reason this estimate is wrong: the auth dependency resolves faster than expected and the team accelerates to compensate for other delays."

---

## Quality Checklist

- [ ] A specific reference class was identified, not just a vague appeal to "similar projects"
- [ ] Prior probability is stated numerically before evidence is introduced
- [ ] Both upward and downward updating evidence are listed with distinct impact estimates
- [ ] The final probability reflects the net of all updates, not just the most salient evidence
- [ ] At least one condition is specified for both high (>70%) and low (<20%) probability scenarios
- [ ] The single-sentence error diagnosis names a concrete mechanism, not a generic hedge

---

## Limitations

- Probability estimates are only as good as the quality of evidence fed in
- Not suitable for situations where any quantitative estimate would be spurious (e.g., unprecedented novel events with no reference class)
- Humans (and models) are systematically overconfident — treat all outputs as a starting point for calibration, not a final answer

---

## Compatible Modules

- `frameworks/second_order_effects.md` — Use to stress-test the downstream consequences of whichever outcome the probability estimate flags as most likely
- `frameworks/systems_thinking.md` — Provides structural context that improves base rate selection and evidence weighting in complex organizational decisions
- `decision_models/pre_mortem.md` — Pairs directly: probabilistic reasoning quantifies the risk; pre-mortem narrates what the failure mode would look like if the low-probability bad outcome materialized
- `decision_models/opportunity_assessment.md` — Use together when the probability estimate feeds into a go/no-go decision requiring upside/downside asymmetry analysis
