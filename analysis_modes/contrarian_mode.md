# Contrarian Mode

**Category:** /analysis_modes
**One-Line Description:** Sustained analytical stance that questions the dominant frame — not for the sake of disagreement, but to surface valuable views that consensus suppresses.

---

## When to Use

- When an entire industry agrees about something — high-signal indicator of an unexamined assumption rather than a settled truth
- When evaluating "best practices" in any domain — best practices often encode the assumptions of the era that produced them, not permanent truths
- Before adopting a popular tool, framework, or strategy — popularity and correctness are not the same variable
- When designing strategy in a competitive space — non-consensus correct views are the only source of durable edge; consensus views are already priced in
- When an AI is producing mainstream framings of a contested issue — LLMs are trained on the distribution of opinions and will reproduce consensus by default unless explicitly instructed otherwise

---

## When Not to Use

- When consensus has been tested, challenged, and survived — disagreeing with well-stress-tested conclusions is not contrarianism, it is status-seeking; scientific consensus on well-replicated phenomena (basic physics, vaccine safety, evolution) is not a candidate for this mode
- When contrarianism would cause direct harm — questioning whether gravity exists before stepping off a ledge is not analysis
- For time-sensitive operational decisions where you need to act on the best available knowledge — this mode is for building views, not for second-guessing in the middle of execution
- When your contrarian instinct is driven by aesthetic preference or tribal identity rather than evidence — "everyone loves this framework and I find it annoying" is not the same as "everyone believes this and here is a specific reason they may be wrong"

---

## Explanation

Most analysis assumes the prevailing frame is correct and works within it. The consensus defines what questions are worth asking, what evidence is relevant, and what conclusions are reasonable. Working inside a frame is efficient — most of the time, consensus exists because it has been tested. But some of the most valuable insights come from rejecting the frame entirely, and those insights will not surface through analysis that takes the frame for granted.

Contrarian Mode is a sustained analytical stance oriented toward a specific question: what does everyone in this domain believe, and what if they are wrong? Peter Thiel's interview question captures it cleanly — "What important truth do very few people agree with you on?" The answers to that question are where real edge lives, because consensus views are available to everyone.

The critical distinction is between genuine contrarian thinking and contrarianism as posture. Posture contrarianism arrives at non-consensus views first and manufactures justifications second. It is primarily a social signal — a way of performing independent thought. Genuine contrarian thinking works the other way: it starts with identifying what everyone believes, asks why they believe it, identifies the structural reasons that belief might persist even if wrong, and constructs the strongest evidence-grounded case for a different view. The discipline runs through the analysis, not around it.

LLMs are specifically prone to the failure mode this addresses. A language model trained on a large corpus will reproduce the distribution of views in that corpus. On contested questions, it will produce consensus framings — not because it has evaluated the evidence, but because consensus views appear most frequently in training data. Explicit contrarian-mode prompting compensates for this structural bias by forcing analysis that would not otherwise surface.

This mode is also distinct from the other adversarial tools in this repository. Red Team Mode attacks a specific plan. Devil's Advocate is a role for balance within a discussion. Adversarial Review critiques a completed artifact. Contrarian Mode is upstream of all of these — it questions whether the frame within which the plan, discussion, or artifact operates is correct in the first place.

The output of Contrarian Mode is not a definitive claim that consensus is wrong. It is a calibrated, evidence-grounded alternative view with explicit falsifiability conditions. The goal is to make the non-consensus position available for evaluation — to surface the view that would not otherwise make it into the analysis.

---

## Prompt Template

```text
You are operating in Contrarian Mode.

Your role: analyst oriented toward questioning dominant frames. You are not disagreeing for effect — you are looking for important views that consensus suppresses. Your job is to construct the strongest evidence-grounded non-consensus position on the topic below, and to do so through analysis, not posture.

Topic: [DESCRIBE THE DOMAIN, DECISION, OR QUESTION]
Consensus view: [STATE WHAT MOST INFORMED PEOPLE IN THIS DOMAIN BELIEVE — THE MAINSTREAM POSITION]

Step 1 — Map the consensus
List the 4–6 load-bearing beliefs that compose the consensus view. These are the things "everyone knows" in this domain — the claims that most practitioners treat as background truth rather than as hypotheses.

Step 2 — Interrogate each belief
For each load-bearing belief:
- Why do people believe this? What is the actual evidence base, and what are the structural reasons this belief persists (incentives, selection effects, historical path dependence, status dynamics)?
- What would have to be true for this belief to be wrong — specifically? Not "it could be wrong" but: what concrete mechanism, overlooked data, or misapplied framework would explain why smart people converged on the wrong view?

Step 3 — Construct the non-consensus position
Based on Step 2, build the strongest evidence-grounded contrarian position. This is not a list of doubts — it is a coherent alternative view that a thoughtful, informed person could actually hold. Anchor it in specific reasoning and observable facts, not in aesthetic preference or tribal differentiation.

Step 4 — Calibrate
If this contrarian view is correct, what would we expect to observe? Name 2–3 specific, checkable predictions that follow from it.
What evidence would falsify this contrarian view? What would you need to see to conclude the consensus is actually right?

Step 5 — Honest assessment
Rate the contrarian position: [PROBABLY WRONG BUT WORTH CONSIDERING / PLAUSIBLE AND UNDERWEIGHTED / LIKELY CORRECT AND SUPPRESSED]
Identify the single most important reason someone would reject this view — and whether that reason is compelling.

Do not soften the contrarian position to make it more palatable. If the analysis leads somewhere uncomfortable, go there.
```

---

## Input Variables

| Variable | Description | Example |
|---|---|---|
| `[DESCRIBE THE DOMAIN, DECISION, OR QUESTION]` | The subject area or specific question being analyzed | "go-to-market strategy for B2B SaaS companies" |
| `[STATE WHAT MOST INFORMED PEOPLE IN THIS DOMAIN BELIEVE]` | The mainstream consensus position — stated charitably and specifically | "product-led growth is the superior GTM motion for B2B SaaS because it lowers CAC, accelerates time-to-value, and produces more qualified expansion revenue" |

---

## Example Input

**Topic:** Go-to-market strategy for B2B SaaS companies
**Consensus view:** Product-led growth (PLG) is the best GTM motion for B2B SaaS — lower CAC, faster adoption, self-serve revenue that scales without headcount, and a better signal of genuine product-market fit than sales-driven growth.

---

## Example Output

**Step 1 — Load-bearing beliefs of the PLG consensus**
1. Self-serve adoption signals genuine demand better than sales-influenced adoption
2. Viral/bottom-up product spread reduces CAC relative to top-down sales
3. PLG companies achieve better net revenue retention because expansion is product-driven
4. The freemium or trial funnel produces a qualified pipeline that converts at lower cost than outbound
5. Enterprise deals follow from individual user adoption — product usage creates the enterprise sale
6. PLG is more defensible because it builds product-centric culture and flywheel dynamics

**Step 2 — Interrogation**

*Belief 1 (self-serve = genuine demand):* This belief emerged during a period of exceptionally cheap capital when companies could run long free-to-paid conversion cycles. The evidence base is dominated by companies — Slack, Figma, Notion — that benefited from specific conditions: consumer-like UX, collaborative use cases, and viral network structures. Most B2B SaaS does not have these properties. The selection effect is significant: we observe PLG success stories precisely because survivorship bias removes the companies that attempted PLG and failed to convert.

*Belief 2 (PLG lowers CAC):* True for the visible acquisition cost, but PLG companies frequently carry high invisible costs in product investment to support self-serve onboarding, in support burden from low-ACV free users, and in the conversion infrastructure required to move users from free to paid. The comparison to sales-driven CAC is often made on marketing spend alone.

*Belief 5 (individual users create enterprise deals):* The "land and expand" model assumes that individual user adoption translates upward into enterprise purchasing decisions. This mechanism works in collaborative tools (Slack, Figma) but breaks down in categories where purchasing decisions are made by economic buyers before individual deployment — infrastructure, security, compliance, data tooling. In these categories, bottom-up adoption may never reach the economic buyer at all.

**Step 3 — Non-consensus position**

PLG is a superior GTM motion for a narrow category of B2B products: those with strong collaborative or social features, consumer-like UX, low onboarding complexity, and viral mechanics. For the majority of B2B SaaS — products that solve coordination, infrastructure, or workflow problems for economic buyers rather than end users — PLG is an expensive mismatch that trades the cost-efficiency of direct sales for the cost-inefficiency of building and maintaining a self-serve motion that the product's use case does not actually support.

The consensus around PLG is partly a marketing phenomenon: PLG is a compelling story for investors (efficient, scalable, product-led) and for founders (we don't need to build a sales team). This creates strong incentives to adopt the framing and frame success stories within it, independent of whether PLG was actually the causal factor in those successes.

The contrarian position: for most B2B SaaS companies, a well-run direct sales motion with tight ICP definition will outperform PLG on payback period, revenue quality, and conversion efficiency — and the opportunity cost of building PLG infrastructure will compound negatively over time.

**Step 4 — Calibration**

If this is correct, we would expect to observe:
- PLG-first companies in non-collaborative B2B categories showing worse CAC payback and higher churn than equivalent sales-led companies in the same category
- High rates of PLG-to-sales-led motion pivots among Series B/C companies that adopted PLG early under investor pressure
- Systematic underreporting of PLG infrastructure costs (product, support, conversion tooling) in benchmarks that compare PLG CAC favorably to sales CAC

Falsification conditions: if PLG companies in non-collaborative B2B categories show equivalent or better unit economics after full-cost accounting — including product investment in self-serve, free-tier support, and conversion infrastructure — then the consensus is likely correct and this contrarian view is wrong.

**Step 5 — Assessment**

Rating: PLAUSIBLE AND UNDERWEIGHTED

The single most common objection: "But Slack and Figma..." — which is precisely the survivorship bias mechanism described above. The objection is not compelling because it proves the point: the consensus is built on a small number of highly visible success stories with specific structural properties that most B2B products do not share.

---

## Quality Checklist

- [ ] Contrarian view is grounded in evidence and reasoning, not posture — there is a specific mechanism, not just a claim of disagreement
- [ ] Load-bearing beliefs are stated charitably and specifically — the consensus is engaged with at its strongest, not a strawman version
- [ ] Structural reasons for consensus persistence are identified (incentives, selection effects, path dependence) — not just "people are wrong"
- [ ] Non-consensus position is coherent — a thoughtful person could hold it, not just raise it as a question
- [ ] Falsification conditions are specific and checkable — "I would be wrong if I observed X" is stated explicitly
- [ ] The analysis goes somewhere uncomfortable rather than hedging toward a moderate synthesis that pleases everyone
- [ ] Calibration predictions are specific enough to be testable, not just directional gestures

---

## Limitations

- Contrarianism is a known source of status-seeking pseudo-insight — the mode can produce contrarian-shaped output that is actually just shallow disagreement dressed in analytical language; the quality checklist is a partial guard against this, but human judgment is still required
- Some consensus exists because it is correct — the mode is not a reason to dismiss consensus, it is a reason to examine it; the output should be evaluated on its merits, not adopted because it is non-consensus
- LLMs will produce contrarian output that sounds well-reasoned but may be missing domain-specific evidence the model simply does not have; treat high-confidence contrarian outputs with additional skepticism in specialized fields
- The mode is most valuable when paired with domain expertise — a contrarian frame applied to a domain the analyst does not understand well produces confident-sounding nonsense
- There is an asymmetry of social costs: acting on a contrarian view that turns out to be wrong is more visible than acting on consensus that turns out to be wrong; this mode surfaces the analysis but does not resolve that asymmetry

---

## Compatible Modules

- **`analysis_modes/red_team_mode.md`** — After contrarian mode identifies a non-consensus view, use red team mode to attack that view with the same rigor applied to the consensus; this prevents substituting one unexamined position for another
- **`critique_loops/devils_advocate.md`** — Where contrarian mode is a sustained analytical stance, devil's advocate is a role for structured balance in a discussion; use devil's advocate to surface the best counter-arguments to the contrarian position before committing to it
- **`frameworks/steelmanning.md`** — Run steelmanning on the consensus view before applying contrarian mode; the contrarian position is only valuable if it is responding to the strongest version of what it challenges
- **`frameworks/first_principles.md`** — First principles and contrarian mode are natural complements: first principles strips away inherited assumptions, contrarian mode asks which of those stripped assumptions was load-bearing for the consensus view and why
