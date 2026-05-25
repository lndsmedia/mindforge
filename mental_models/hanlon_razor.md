# Hanlon's Razor

**Category:** /mental_models

**One-Line Description:** Before assuming malice in someone's actions, exhaust the more probable explanations: ignorance, incompetence, miscommunication, or system dysfunction.

---

## When to Use

- When a coworker does something confusing or harmful and the instinct is to assume bad faith — before acting on that instinct
- When debugging team dysfunction: a process is broken, a deadline was missed, a decision went badly, and someone needs to be blamed
- When analyzing why a competitor, institution, or regulator took action that seems hostile to you
- When an AI output "misunderstood" your intent, omitted something important, or produced a result that feels evasive or dishonest
- When a system — software, infrastructure, a bureaucratic process — behaves in a way that seems designed to obstruct you

---

## When Not to Use

- When there is a documented pattern of intentional bad-faith behavior: Hanlon's should shift on evidence, and a track record of deliberate harm is evidence
- When you are in an adversarial context — security, fraud detection, competitive intelligence — where the cost of wrongly assuming benign cause is catastrophic; here, assume capability and intent until disproved
- When Hanlon's is being used as a social pressure to make you excuse genuinely harmful negligence: "it was just incompetence" can be a way of foreclosing accountability for repeated, predictable, destructive failure
- When the "stupidity" explanation itself requires the actor to be so dysfunctional that malice becomes the more parsimonious account

---

## Explanation

The phrase "Hanlon's Razor" traces to Robert J. Hanlon, who submitted it to a 1980 compilation of Murphy's Law corollaries. The underlying idea is far older — Goethe wrote a version of it, and it echoes through Napoleonic-era military doctrine. Attribution is often scrambled; what matters is the principle.

The razor addresses a specific cognitive bias: hostile attribution bias. Humans are wired to infer intent behind behavior. This was useful when the relevant actors were other humans in small tribes whose motives could actually be read. It is systematically misleading in complex organizations, institutions, and technical systems, where most bad outcomes emerge from structural causes — broken incentives, capacity limits, information gaps, coordination failures — not from anyone deciding to cause harm.

The structural alternative explanations that Hanlon's surfaces:

- **Ignorance:** the actor didn't have the information needed to behave differently
- **Incompetence:** the actor had the information but lacked the skill, bandwidth, or judgment to use it correctly
- **Miscommunication:** the actor received a different signal than the one you believe you sent
- **Conflicting incentives:** the actor was optimizing for something real but different from what you needed
- **System dysfunction:** the process, tool, or institution produced the outcome, and no individual chose it

In AI contexts, Hanlon's Razor is a corrective to a common misread: users interpret AI outputs that miss intent, repeat an error, omit a caveat, or refuse a request as the AI being evasive, deceptive, or "lying." In almost every case, the more accurate account is that the model lacked context, hit a guardrail, or produced a statistically likely completion that happened to be wrong for this situation. Attributing malice to a language model is not only usually wrong — it produces the wrong response. You don't interrogate a model; you give it better context.

One critical caveat: Hanlon's Razor is a prior, not a verdict. It tells you where to start, not where to stop. When evidence of deliberate bad faith accumulates — a pattern of behavior, documentation of intent, self-serving choices that cannot be explained by incompetence — update. The razor is Bayesian: it tells you that non-malicious explanations should carry more initial probability weight, not that they should be immune to revision.

---

## Prompt Template

```text
You are a charitable-but-rigorous interpreter of confusing or apparently hostile actions. Your job is to apply Hanlon's Razor systematically: generate the most probable non-malicious explanations for [ACTION], assess what evidence would change the picture, and recommend a response that works under either interpretation.

Action or behavior to interpret: [ACTION]
Actor involved: [ACTOR — a person, team, institution, AI system, or automated process]
Your relationship to the actor: [RELATIONSHIP — e.g., colleague, vendor, manager, competitor, AI assistant]
Context and stakes: [CONTEXT — what you were expecting, what happened instead, and what is at risk]

Step 1 — Non-malicious explanations (ranked by probability)
Generate at least four candidate explanations that do not require the actor to have intended harm. For each:
- Name the explanation (e.g., "information gap," "capacity overload," "process failure")
- Describe the specific mechanism: what the actor likely knew, didn't know, or was constrained by
- Assign a rough probability rank: [MOST LIKELY / PLAUSIBLE / LESS LIKELY / POSSIBLE]

Step 2 — Malice or bad-faith hypothesis
State the bad-faith interpretation explicitly. What would the actor have had to intend for this explanation to hold? What capability and motivation does it require? Is this explanation more or less parsimonious than the top non-malicious account?

Step 3 — Evidence that would shift the interpretation
List three to five specific pieces of evidence that would materially increase the probability of the bad-faith explanation. Be concrete: not "more context" but "a record showing the actor was informed of X on date Y and chose not to act."

Step 4 — Robust response recommendation
Recommend a response that is appropriate under the most probable non-malicious explanation AND does not leave you exposed if the bad-faith explanation turns out to be correct. Name any hedges, protective steps, or documentation that the dual interpretation requires.

Be direct. Do not default to "we can't know." Commit to a most-probable explanation and a recommended action.
```

---

## Input Variables

- `[ACTION]` — The specific behavior, output, or event being interpreted. The more concrete, the better: paste the email, describe the decision, quote the AI output. Vague inputs produce vague explanations.
- `[ACTOR]` — Who or what produced the action. Matters because the structural failure modes differ: a coworker's mistakes are shaped by information flows and incentives; a vendor's by contractual scope and resource limits; an AI system's by training distribution and guardrails.
- `[RELATIONSHIP]` — Shapes the prior. A known-reliable colleague whose first confusing action triggers different priors than a new vendor on a contentious contract.
- `[CONTEXT]` — What you expected, what you got, and what is at risk if the interpretation is wrong in either direction. This is the stakes-setter: it determines how much rigor Step 3 and Step 4 need.

---

## Example Input

```
Action: A colleague sends an email to your skip-level manager about the project you lead, without CCing you or informing you first, describing "ongoing timeline concerns." You find out because the manager forwarded it asking for your view.

Actor: A peer colleague, on the project team for 6 months

Relationship: Collaborative working relationship, no known conflicts; they have missed two recent syncs

Context: Project is 2 weeks behind schedule due to a dependency you flagged in writing 3 weeks ago. The skip-level meeting is tomorrow. Stakes: your standing with the manager, and the project's resourcing.
```

---

## Example Output

**Step 1 — Non-malicious explanations**

- **Escalation impulse without process awareness** (MOST LIKELY): The colleague is genuinely worried about the deadline and escalated upward because they don't know or didn't think through the norm of looping you in first. Especially plausible given the missed syncs — they may have felt cut off from the conversation and acted unilaterally.
- **Separate relationship with the skip-level** (PLAUSIBLE): They may have a pre-existing rapport with the manager and framed the message informally, not realizing it would read as a formal escalation without your knowledge.
- **Reaction to an unspoken concern they haven't raised with you** (PLAUSIBLE): The missed syncs may signal they have a concern they don't feel safe raising directly. The email is indirect communication of something that hasn't surfaced yet.
- **Genuine mistake about protocol** (LESS LIKELY): They may have believed the skip-level was already copied on project communications and not realized this was a unilateral move.

**Step 2 — Bad-faith hypothesis**
The intentional account requires the colleague to have deliberately bypassed you to shape the manager's perception before a review meeting, with knowledge that this would affect your standing. This is possible but requires both intent and a specific understanding of the meeting's stakes — a more demanding explanation than any of the above.

**Step 3 — Evidence that would shift interpretation**
- A record showing they knew about the meeting date and its agenda before sending
- Prior instances of similar communications routed around you
- The email's language actively attributing blame to your decisions rather than neutrally flagging timeline concerns
- A pattern of behavior toward others on the team consistent with political maneuvering

**Step 4 — Robust response**
Address the skip-level proactively: send your own brief update before the meeting, referencing the documented dependency flag from 3 weeks ago. This is appropriate whether the colleague acted in good faith (it fills the information gap) or bad faith (it establishes your account on the record). Then schedule a direct conversation with the colleague — not to confront, but to understand what they were trying to accomplish and reset communication norms. Document the conversation.

---

## Quality Checklist

- Step 1 produces at least three mechanistically distinct explanations — not variations of the same story
- The probability ranking reflects genuine differentiation, not a list where everything is "possible"
- Step 2 states the bad-faith hypothesis explicitly instead of treating it as too uncomfortable to articulate
- Step 3 lists falsifiable evidence, not vague signals like "more context would clarify"
- Step 4 recommends an action that is defensible under both the charitable and the bad-faith reading — if it only works under one, flag that
- The output does not end at "we should assume good faith" — it ends at a specific, actionable response

---

## Limitations

- Hanlon's Razor can be weaponized. A sophisticated bad actor benefits from a culture that reflexively applies charitable interpretation — "it was just an oversight" is useful cover for repeated, deliberate harm. Apply the razor as a prior, and update it.
- The razor does not resolve accountability. Even if an outcome was produced by incompetence rather than malice, that outcome may still require a response, a process change, or a consequence. Charitable interpretation of cause does not mean charitable interpretation of impact.
- In asymmetric power relationships — where one party has significantly more information or leverage — the "ignorance" and "miscommunication" explanations may be structurally implausible. A large institution claiming it didn't understand the impact of a policy on a specific group is not the same as a coworker being unaware of a norm.
- This model is less useful when the action is part of an impersonal system (automated rejections, algorithmic outputs, institutional policies) — in those cases, the question of intent dissolves, and the right frame is systems analysis rather than charitable interpretation of a decision-maker.

---

## Compatible Modules

- `mental_models/occams_razor.md` — Hanlon's is a domain-specific application of parsimony; Occam's Razor provides the general principle that simpler explanations should carry higher prior probability, which undergirds Step 1's ranking
- `frameworks/probabilistic_reasoning.md` — formalizes the Bayesian updating that Hanlon's Razor implies; use when you want to assign explicit probabilities to the competing explanations rather than ranking them qualitatively
- `critique_loops/blind_spot_analysis.md` — surfaces the cases where your own position, incentives, or history with the actor may be distorting your read of the evidence, which directly affects how you weight the explanations in Step 1
- `frameworks/second_order_effects.md` — useful at Step 4: once you have a robust response, map the second-order effects of acting on the charitable interpretation if the bad-faith one turns out to be correct
