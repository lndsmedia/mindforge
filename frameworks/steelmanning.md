# Steelmanning

**Category:** /frameworks

**One-Line Description:** Build the strongest version of an opposing argument before evaluating or responding to it — anything less is engaging with a weaker opponent than reality presents.

---

## When to Use

- Before publishing a critique of an idea, policy, or argument — to ensure you're attacking the real position, not a convenient caricature of it
- Before deciding against an option — to confirm you've genuinely engaged with the best case for it, not just the weakest
- When an AI returns a "balanced both-sides" response that feels suspiciously easy to dismiss — that output is almost certainly a strawman of one or both positions
- In a debate or negotiation — a steelman delivered to your counterpart signals intellectual honesty and often produces faster resolution than point-scoring
- When refining your own position — the steelman of the opposition is the strongest stress-test your view will ever face; surviving it is the only honest way to claim confidence

---

## When Not to Use

- When the opposing view is demonstrably bad faith or driven by documented malicious intent — steelmanning is a known exploitation vector; bad-faith actors will use a well-constructed steelman of their position as manufactured legitimacy
- When decision speed matters more than rhetorical completeness — steelmanning is a deliberate, slow process; for fast-moving operational decisions, an abbreviated version of the opposing case is sufficient
- When the opposing position involves direct harm to specific people, and engaging with it at length lends it undeserved legitimacy — know when a position deserves engagement and when it deserves a bright-line rejection
- When you've already steelmanned and updated — don't steelman the same position repeatedly as a form of epistemic procrastination

---

## Explanation

Steelmanning is the practice of constructing the strongest possible version of an opposing argument before you evaluate or respond to it. It is the explicit inverse of strawmanning — which is attacking a weakened, distorted version of a view so that the defeat is easy. A strawman defeat proves nothing. A steelman defeat is actually persuasive.

The modern usage of the term is most often credited to Chana Messinger and the rationalist community of the 2010s, but the underlying intellectual discipline is far older. Aristotle argued that understanding opposing positions on their own terms was a precondition for genuine dialectic. John Stuart Mill wrote in *On Liberty* that a person who "knows only their own side of the argument knows little of that." The discipline of reading primary sources rather than critics of primary sources is steelmanning applied to the history of ideas.

The clearest articulation of the rule comes through Daniel Dennett, who credits it to Anatol Rapoport: before criticizing someone's position, you must be able to state it so clearly, vividly, and fairly that they would say, "Yes, that's exactly what I mean — and you've made it slightly better." Only once you've passed that test have you earned the right to disagree.

The two-step structure is critical and non-negotiable:

1. **Construct** the strongest opposing case as if you genuinely believed it — identify the best evidence, the most sophisticated version of the argument, the strongest objections to your own position.
2. **Only then evaluate** — respond to that strongest version, not the version that's easiest to dismiss.

This sequence matters because it addresses motivated reasoning directly. You cannot lazily dismiss a position you've genuinely engaged with. The act of construction forces contact with the real argument.

In AI contexts, this discipline is particularly important. LLMs are heavily reinforced toward agreeable, helpful responses. When asked to "consider both sides," models tend to produce a sanitized, centrist version of each position that offends no one and challenges nothing. Explicit steelman prompting — with the two-step sequence built into the prompt structure — produces engagement with the actual strongest opposing position rather than a diplomatically softened proxy. A steelman that you then reject is also more persuasive to any reader: it demonstrates you engaged seriously, not strategically.

---

## Prompt Template

```text
You are a steelmanning engine. Your task is not to be balanced — it is to be rigorous.

My position: [STATE YOUR POSITION CLEARLY IN 1-3 SENTENCES]

The opposing position: [STATE THE OPPOSING POSITION IN 1-3 SENTENCES]

Step 1 — Steelman Construction
Construct the strongest possible version of the opposing position as if you genuinely believed it. Do not produce a moderate, middle-ground version. Produce the most sophisticated, well-informed, internally consistent case for the opposing view. Ask: what would a thoughtful expert who holds this position argue? What are the strongest philosophical, empirical, and practical foundations for it?

Step 2 — Evidence Identification
What is the strongest specific evidence supporting the opposing position? Identify:
- The most compelling empirical evidence or data
- The best real-world examples or case studies that support it
- The strongest theoretical or logical arguments underlying it
- The most credible expert voices or intellectual traditions that hold this view

Step 3 — Honest Evaluation
Now — and only now — respond to the steelmanned version. Does it succeed in challenging your original position? Where does it hold up under scrutiny? Where does it fail, and why? Be specific about which parts of the steelman you find genuinely compelling vs. ultimately unpersuasive.

Step 4 — Position Update
State explicitly how your original position has been modified (if at all) by genuinely engaging with the steelman. If your position is unchanged, explain what would have to be true for the steelman to have persuaded you.

Final output: A one-paragraph summary of your updated position that acknowledges the strongest opposing arguments and explains why you still hold (or have revised) your view.
```

---

## Input Variables

- `[STATE YOUR POSITION CLEARLY IN 1-3 SENTENCES]` — Your actual view; be concrete enough that a proponent of the opposing position would recognize what they're disagreeing with
- `[STATE THE OPPOSING POSITION IN 1-3 SENTENCES]` — The position you're steelmanning; do not pre-weaken it in how you state it here

---

## Example Input

```
My position: We should not build a mobile app — our web product is sufficient and native app development will fragment our engineering capacity.

The opposing position: We should build a mobile app as soon as possible.
```

---

## Example Output

**Step 1 — Steelman Construction**

> The case for building a mobile app is not primarily about feature parity with the web product — it's about behavioral access and retention. Mobile apps operate in the ambient layer of users' lives in a way that web products simply cannot. Push notifications create re-engagement loops that email cannot replicate. Lock-screen and home screen real estate is a form of brand presence with no web equivalent. For products where habit formation matters — task management, health, communication, finance — native mobile is not a distribution channel, it is the product. The strongest version of this argument is: if our product's value depends on regular, low-friction user behavior, then refusing to build mobile is not a resourcing decision, it is a product design decision — one that structurally caps engagement regardless of how good the web product becomes.

**Step 2 — Evidence Identification**

> - Mobile devices account for more than 60% of global web traffic, but native apps account for 92% of time spent on mobile — users default to apps, not browsers, when apps exist
> - Retention curves for native apps are consistently higher than mobile web equivalents at 30 and 90 days in head-to-head product comparisons (Adjust and AppsFlyer cohort data)
> - For habit-forming products, the home screen placement effect is empirically real: apps with home screen placement see 4-6x more daily opens than browser bookmarks for the same product
> - Competitors who have built native apps in this category have demonstrated materially stronger retention and LTV metrics, suggesting mobile is not optional for this use case

**Step 3 — Honest Evaluation**

> The steelman is strongest on retention and behavioral access — these are genuine structural advantages of native apps that cannot be fully replicated with a progressive web app. The argument that "mobile is the product, not a channel" is a serious challenge to the original position for any product where daily habit formation matters. The steelman is weakest on the resource question: it does not engage with the real engineering cost of maintaining two codebases, the app store dependency risk, or the organizational distraction of parallel product development. The strongest version of the opposition earns the concession that this is a more serious question than "web is sufficient."

**Step 4 — Position Update**

> Original position is conditionally revised: if our product's value is independent of daily habit formation and ambient access, the original position holds. If our analytics show that users who engage more frequently have meaningfully better outcomes, then the steelman substantially weakens the original position and mobile becomes a strategic necessity, not a resource question. The updated position: delay the mobile app until we have evidence on engagement frequency as a leading indicator of retention and value — then revisit with that data as the deciding factor.

---

## Quality Checklist

- The steelman in Step 1 represents a position the strongest proponent would recognize and endorse — not a moderated or diplomatically softened version
- The steelman is more sophisticated than the version of the opposing argument you would have produced without this process
- Step 2 contains specific evidence, not vague gestures at "research suggests" — name the mechanism, the data, the tradition
- Steps 3 and 4 are not predetermined — if your conclusion in Step 4 is identical to your starting position with zero concessions, the steelman was not genuinely constructed
- The final summary acknowledges the steelman's strongest points even if they are ultimately rejected
- No strawman was smuggled back in during the evaluation phase — the evaluation engages with the Step 1 version, not a weakened restatement of it

---

## Limitations

- Some opposing views genuinely do not deserve steelmanning — this discipline applies to legitimate disagreements between reasonable positions, not to views grounded in documented dishonesty or demonstrable factual error
- The steelman can become a strawman of itself if constructed lazily — a mediocre steelman gives false confidence that you've done the work when you haven't; the test is always whether the proponent would recognize and endorse it
- Steelmanning takes time and genuine intellectual effort; it is not a substitute for depth in the domain — a steelman constructed without real knowledge of the opposing field will be shallow regardless of how the prompt is structured
- AI-generated steelmans should be checked against primary sources in the opposing tradition for high-stakes decisions; the model's training may underrepresent minority or heterodox positions
- Repeated steelmanning of the same position without updating is a form of motivated reasoning in reverse — using the discipline as a performance of open-mindedness without genuine openness

---

## Compatible Modules

- `analysis_modes/red_team_mode.md` — complementary but distinct: red team attacks your position directly, steelmanning reconstructs the opposing position honestly; use both to triangulate the full adversarial landscape
- `critique_loops/devils_advocate.md` — the devil's advocate generates objections to pressure-test a position; steelmanning goes deeper by reconstructing the full intellectual case, not just objections
- `frameworks/dialectical_thinking.md` — the natural structural complement: steelmanning constructs the antithesis at full strength before synthesis; dialectical thinking provides the framework for moving from thesis through steelmanned antithesis to a genuinely updated synthesis
- `critique_loops/adversarial_review.md` — use adversarial review after steelmanning to pressure-test the updated position that survived engagement with the steelman
