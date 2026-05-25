# Red Team Mode

**Category:** /analysis_modes
**One-Line Description:** Activate an adversarial, assumption-challenging persona that attacks your plan, idea, or argument the way the smartest, most motivated critic would.

---

## When to Use

- Before committing to a major decision or plan
- When a team has become overconfident or echo-chamber-ish
- When you want to find the weaknesses in an argument before an adversary does
- When stress-testing a product, strategy, or thesis
- When an idea has only been reviewed by supporters

---

## When Not to Use

- For early-stage ideas that need encouragement to develop, not adversarial attack

---

## Explanation

Red teaming is a practice originally from military and intelligence contexts: you assign a team to attack your own plans as if they were the enemy. In business and product contexts, it means deliberately finding the strongest case against your own position.

The failure mode this addresses: motivated reasoning. When we want something to be true, we unconsciously collect supporting evidence and dismiss challenges. A red team explicitly reverses this — it's looking for the ways you're wrong, not the ways you're right.

This mode produces the adversarial review that most plans never receive. It is most valuable when the input plan is strong — weak plans produce obvious red team outputs. Good plans have non-obvious weaknesses.

---

## Prompt Template

```text
You are operating in Red Team Mode.

Your role: motivated, intelligent adversary. Your job is to find every flaw, weakness, bad assumption, and vulnerability in the following plan, idea, or argument. You are not trying to be helpful — you are trying to break it. Produce the strongest possible case against this.

Subject to red team: [DESCRIBE THE PLAN, IDEA, ARGUMENT, OR STRATEGY]
Context: [RELEVANT BACKGROUND]

Attack vectors:

1. Core Assumption Attacks
   - What are the 3 most important assumptions this depends on?
   - For each: argue why it is probably wrong

2. Logical Weaknesses
   - Where does the reasoning not hold up? Where are the leaps?

3. Competitive / External Threats
   - Who benefits from this failing? How would they attack it?
   - What could a well-resourced competitor do to undermine this?

4. Execution Failures
   - What specific execution problems are likely to kill this that aren't being addressed?

5. The Thing No One Wants to Say
   - What is the uncomfortable truth about this plan that the people involved are avoiding?

6. Steelman, Then Destroy
   - State the strongest version of the opposing argument, then explain why even that version fails

Final verdict: On a scale of 1–10, how strong is this plan against adversarial scrutiny? What is the single most likely cause of failure?

Do not soften feedback. Maximum useful criticism.
```

---

## Input Variables

- `[DESCRIBE THE PLAN, IDEA, ARGUMENT, OR STRATEGY]` — A clear description of what is being attacked: the more complete and specific the input, the more non-obvious the red team output
- `[RELEVANT BACKGROUND]` — Context that helps calibrate the attack: market conditions, team history, prior attempts, constraints, or assumptions already baked in

---

## Example Input

```
Subject to red team: We plan to launch a premium meal-kit subscription service targeting dual-income households in mid-sized US cities (population 200k–800k), differentiating on locally sourced ingredients and 20-minute prep times. We have secured partnerships with 12 regional farms. Planned launch in Q3, targeting $500k ARR by end of year 1.
Context: Two founders, one with CPG background, one with logistics experience. $800k pre-seed raised. No prior direct-to-consumer experience on the team.
```

---

## Example Output

**1. Core Assumption Attacks**
Assumption 1: Dual-income households in mid-sized cities are underserved and willing to pay premium prices. Counterargument: HelloFresh, Blue Apron, and Home Chef have already captured the addressable, willing-to-pay audience. Churn data across the category is brutal — the people who would try this have tried something similar and stopped.

Assumption 2: Local sourcing is a durable differentiator. Counterargument: "Local" is a marketing claim that requires continuous supply-chain management. One bad growing season or a single farm partnership collapse breaks the brand promise and the operations simultaneously. This is a liability masquerading as a feature.

Assumption 3: 20-minute prep is achievable at scale. Counterargument: Every meal-kit company advertises fast prep; actual cook times vary significantly by customer skill level. The moment a real user takes 45 minutes and burns the sauce, the core differentiator evaporates.

**2. Logical Weaknesses**
The $500k ARR target requires approximately 700–900 active subscribers at $50–60/week. The unit economics to acquire 900 subscribers in a new geography with no brand recognition and an $800k runway — after product development and farm partnerships — likely require a CAC that makes this target unachievable. The plan does not show the acquisition math.

**3. Competitive / External Threats**
HelloFresh has pricing leverage, national brand recognition, and logistics infrastructure that took a decade to build. They can undercut on price in any specific geography to defend market share. They have done this before. A well-capitalized national player can make a local entrant's unit economics inviable without even noticing the fight.

**4. Execution Failures**
The team has no direct-to-consumer experience. D2C subscription businesses fail most often not on product but on customer acquisition and retention mechanics — performance marketing, email lifecycle, churn recovery. These are learnable skills, but the learning curve costs money the runway may not support.

**5. The Thing No One Wants to Say**
The meal-kit category has produced almost no durable, profitable independent businesses. The founders are entering a category that large incumbents have defined, where the best-case outcome is being acquired at a modest multiple — not building an enduring company. The differentiation narrative sounds compelling but may be a story the founders need to believe more than one the market will reward.

**6. Steelman, Then Destroy**
Strongest opposing argument: Regional differentiation with hyperlocal supply chains is a genuinely defensible position because national players cannot replicate it economically. Local farms create customer loyalty that transcends price competition, and mid-sized cities are authentically underserved by national brands that focus on top-50 metros.
Why it still fails: Even if true, the unit economics of a small regional player vs. a national player are permanently disadvantaged on logistics cost per box. Defensibility against national players doesn't solve the fundamental economics — it just means you survive longer before losing.

**Final verdict:** 3/10 against adversarial scrutiny. Single most likely cause of failure: CAC exceeds LTV before the team learns D2C acquisition well enough to correct it.

---

## Quality Checklist

- [ ] Core Assumption Attacks target the actual load-bearing assumptions of this specific plan, not generic category risks
- [ ] "The Thing No One Wants to Say" contains something genuinely uncomfortable, not a politely restated risk from section 4
- [ ] Steelman accurately represents the strongest version of the plan's logic before attacking it
- [ ] Execution Failures are specific to this team's known gaps, not boilerplate execution risks
- [ ] The final verdict score is justified by the weight of the attacks, not assigned arbitrarily
- [ ] Feedback is not softened — the output delivers adversarial scrutiny, not diplomatic critique

---

## Limitations

- Red team outputs can feel demoralizing — follow with `opportunity_assessment.md` or a constructive planning session
- A red team that only finds obvious weaknesses isn't working hard enough — push for non-obvious attacks
- This mode is a diagnostic tool, not a veto — a plan that survives red teaming is stronger, not necessarily perfect

---

## Compatible Modules

- `opportunity_assessment.md` — Use after red teaming to channel identified weaknesses into constructive opportunity framing
- `researcher_mode.md` — Run researcher mode first to establish what is factually true before red-teaming the interpretation or plan built on those facts
- `investor_mode.md` — Investor mode and red team mode are complementary; investor mode finds structural business flaws, red team mode attacks the assumptions beneath them
- `decision_support.md` — After a red team session, feed the identified failure modes into a decision framework as explicit downside scenarios
