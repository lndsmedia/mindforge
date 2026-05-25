# Occam's Razor

**Category:** /mental_models

**One-Line Description:** Among hypotheses that equally fit the evidence, prefer the one requiring the fewest unverified assumptions — but only when they truly fit equally.

---

## When to Use

- When debugging a system failure and you have multiple competing explanations ranging from mundane to elaborate
- When explaining why a business metric moved and you need to rank hypotheses before investigating
- When analyzing AI model behavior that appears surprising or anomalous
- When evaluating a narrative that explains an event through a chain of unlikely actors and hidden coordination
- When choosing between competing theories of user behavior, market dynamics, or technical root causes — and the evidence doesn't yet discriminate between them

---

## When Not to Use

- When the simple explanation only fits the evidence because inconvenient data points are being ignored — using the razor to flatten contradictory evidence is not parsimony, it is motivated reasoning
- When the domain genuinely has layered causation (e.g., systems with strong feedback loops, multi-actor markets, codebases with deep coupling) and the simple explanation is a hope rather than a hypothesis
- When selection effects are operating: in domains where only certain outcomes are visible, the "obvious" cause may be consistently wrong precisely because the cases that would falsify it never surface
- When speed pressure is causing the razor to be invoked as a shortcut rather than a genuine comparative evaluation of explanatory power

---

## Explanation

William of Ockham, a 14th-century English friar and scholastic philosopher, articulated the principle that became the razor: *entia non sunt multiplicanda praeter necessitatem* — entities should not be multiplied beyond necessity. The razor is a rule about hypothesis selection under equivalence, not a claim about the nature of reality.

What Occam's Razor actually says: given two explanations that fit the evidence equally well, prefer the one that requires fewer unverified assumptions. The key condition is "equally well." The razor is not a license to prefer simple explanations over accurate ones; it is a tiebreaker between explanations of equal evidential fit.

The most common misuse is applying the razor before the equivalence condition has been checked. An elaborate explanation may be elaborate precisely because it fits more of the evidence. Dismissing it as "too complicated" without first verifying that the simpler explanation actually accounts for all the same data is not parsimony — it is confirmation bias with a philosophical alias.

The proper Bayesian framing makes the logic explicit: each additional unverified assumption a hypothesis requires multiplies the probability that the hypothesis is wrong. A theory requiring five speculative causal links in sequence has a prior probability that is the product of five uncertain probabilities, each less than one. The simpler theory, requiring fewer such links, starts with a higher prior. That prior advantage should be updated as evidence arrives — but it is a real and meaningful starting point.

In AI contexts, the razor is a consistently underused corrective. When a model produces an unexpected output — an unusual refusal, a confident error, a strange stylistic shift — the temptation is to reach for elaborate explanations: emergent behavior, hidden goals, adversarial manipulation. The razor says: check the mundane causes first. Training data contains the pattern. The prompt was ambiguous in a way that triggered a common-case response. A recent fine-tuning step shifted the distribution on this token context. The "strange" behavior is the overwhelmingly probable explanation almost every time. Elaborate explanations for AI behavior are rarely necessary before mundane causes have been exhausted.

The razor is a prior-setting tool. It does not produce the answer; it determines which answer you investigate first.

---

## Prompt Template

```text
You are an Occam's Razor analysis engine. Your job is to evaluate competing explanations for a phenomenon by counting and classifying their assumptions, then recommending the preferred hypothesis — with explicit acknowledgment of remaining uncertainty.

Phenomenon to explain: [PHENOMENON]
Available evidence: [EVIDENCE — list all known data points, observations, or facts; include null results]
Competing hypotheses (if known): [HYPOTHESES — list any candidate explanations already under consideration, or write "generate from evidence"]

Step 1 — Generate or confirm competing hypotheses
List [2–4] distinct hypotheses that could explain [PHENOMENON] given the available evidence. If hypotheses were provided, use those; otherwise derive them from the evidence. Label each H1, H2, etc.

Step 2 — Assumption inventory
For each hypothesis, list every assumption it requires that is not already established by the available evidence. An assumption is any causal link, actor, mechanism, or state of the world the hypothesis requires to be true that has not been directly observed.

Step 3 — Assumption classification
For each assumption in Step 2, classify it as:
- [VERIFIABLE] — can be checked with available data or a tractable investigation
- [SPECULATIVE] — plausible but would require significant new evidence to confirm
- [IMPLAUSIBLE] — requires something with low prior probability given what we know

Step 4 — Assumption count summary
Produce a table:
| Hypothesis | Total assumptions | Verifiable | Speculative | Implausible |
For each hypothesis, compute a weighted complexity score: Verifiable = 1 point, Speculative = 2 points, Implausible = 4 points.

Step 5 — Evidential fit check
For each hypothesis, assess: does it actually explain all available evidence, including null results and anomalies? Flag any evidence point that the hypothesis fails to explain or requires an additional ad hoc assumption to accommodate. A hypothesis that explains less evidence does not qualify for Occam's Razor comparison — it must first be revised or eliminated.

Step 6 — Recommendation
Identify which hypothesis passes the evidential fit check and has the lowest weighted complexity score. State it as the recommended hypothesis.

Then state explicitly:
- What the two highest-impact verifiable assumptions are, and how they could be checked
- What new evidence would cause you to revise the recommendation toward a more complex hypothesis
- The confidence level in this recommendation: [LOW / MEDIUM / HIGH], with a one-sentence justification

Do not treat the recommendation as a conclusion. It is the hypothesis to investigate first.
```

---

## Input Variables

- `[PHENOMENON]` — The event, behavior, or pattern to explain. Be specific. "The server went down" is less useful than "the payment service returned 503 errors for 11 minutes starting at 14:32 UTC on Tuesday, affecting 4% of requests." The more precisely the phenomenon is described, the more precisely assumptions can be enumerated.
- `[EVIDENCE]` — All known data points, including null results and things that did not happen but might have been expected to. Omitting inconvenient evidence here is the primary failure mode of razor misuse. Include the absence of evidence where absence is informative.
- `[HYPOTHESES]` — Candidate explanations already under consideration. If the analysis is exploratory and no prior hypotheses exist, write "generate from evidence" and the prompt will derive candidates from the evidence provided. Supplying existing hypotheses is preferred when domain experts have already scoped the candidate space.

---

## Example Input

```
Phenomenon: Our DAU dropped 12% last week, from 84,000 to 73,900. The drop was sustained across all five days; it did not recover by the weekend.

Evidence:
- No deployment was made the week prior
- Push notification volume was unchanged
- App store ratings did not change
- No major competitor launched a new feature (per public monitoring)
- A/B test running on the onboarding flow was paused on Monday of the drop week
- iOS users down 18%; Android users down 6%
- New user acquisition was flat; the drop is entirely in retention of existing users

Hypotheses: generate from evidence
```

---

## Example Output

**H1:** The paused A/B test was driving a meaningful portion of engagement for the iOS cohort in the treatment group, and pausing it removed that lift.

**H2:** An iOS-specific bug was introduced in the version released two weeks ago and is causing session terminations for a growing installed base on the current version.

**H3:** A change in iOS notification delivery behavior (OS-level, not app-level) reduced re-engagement prompts for iOS users specifically.

**Assumption inventory (abbreviated):**
- H1 requires: the test had a positive engagement effect large enough to explain 18% iOS drop; the treatment group was large enough; pausing removed the effect immediately. All verifiable.
- H2 requires: a bug exists in the current iOS build; the affected user base has grown to ~18% of iOS DAU over two weeks. Verifiable with crash logs and version distribution data.
- H3 requires: Apple made an OS-level change affecting notification delivery; this change affected a meaningful share of the iOS user base; no changelog entry was published (implausible without evidence).

**Complexity scores:** H1: 3 (all verifiable). H2: 3 (all verifiable). H3: 7 (includes one implausible assumption — undocumented OS change).

**Recommendation:** H1 and H2 tie on complexity and both fit the evidence. Investigate in parallel: pull A/B test segmentation data first (fastest to check); pull crash logs and version distribution second. H3 is deprioritized until H1 and H2 are eliminated. Confidence: MEDIUM — the iOS/Android asymmetry is a strong constraint that both H1 and H2 satisfy, but neither has been confirmed.

---

## Quality Checklist

- Every assumption is enumerated explicitly — conclusions that skip assumption-counting are not applying the razor, they are invoking its name
- The evidential fit check is done before the complexity comparison; a simpler hypothesis that explains less evidence is not a valid competitor
- Null results and "things that did not happen" are included in the evidence list
- The output acknowledges uncertainty rather than presenting the recommended hypothesis as the conclusion
- Verifiable assumptions are paired with a specific investigation path — the razor produces an investigation priority, not a final answer
- The recommendation is revisable: the output states what new evidence would overturn it

---

## Limitations

- Counting assumptions is itself a judgment call. There is no objective unit of "assumption," and two analysts may disagree on whether something is one assumption or three. The assumption inventory is a structured heuristic, not an arithmetic proof.
- The razor is a prior, not a verdict. A hypothesis with fewer assumptions is more likely to be true before investigation, but evidence always dominates priors. If the simpler explanation is ruled out by evidence, the more complex one is correct — and that is not a violation of the principle.
- Selection effects can make simple explanations systematically wrong in specific domains. In auditing, fraud detection, security, and adversarial contexts, the population of visible events is filtered by actors who have already anticipated simple explanations and structured their behavior to fit them. The "obvious" explanation may be exactly what the signal was designed to produce.
- The razor operates on the structure of competing explanations, not on their domain plausibility. A hypothesis can have few assumptions and be wrong because those assumptions are quietly implausible — this is why assumption classification (Step 3) matters more than raw count.
- Applying the razor to AI-generated hypotheses requires checking whether the model suppressed complex but accurate hypotheses in favor of simple ones because simplicity is rewarded in training — the razor can introduce systematic bias into hypothesis generation if the model has learned to prefer parsimonious-sounding explanations regardless of evidential fit.

---

## Compatible Modules

- `mental_models/hanlon_razor.md` — a complementary prior for attributing behavior to error before malice; the two razors are often applied in sequence when evaluating whether an anomaly is adversarial
- `frameworks/probabilistic_reasoning.md` — provides the Bayesian formalism that underpins the razor's logic; use when assumption probabilities need to be made explicit and combined
- `problem_decomposition/root_cause_analysis.md` — applies after the razor has selected the most parsimonious hypothesis to investigate; the razor sets the investigation priority, root cause analysis drives the investigation
- `critique_loops/assumption_testing.md` — stress-tests the assumptions the recommended hypothesis depends on; use to check whether the "verifiable" assumptions are actually being verified rather than assumed verified
