# Regret Minimization

**Category:** /decision_models

**One-Line Description:** For high-stakes irreversible decisions, project yourself decades forward and choose the option whose absence you would regret most.

---

## When to Use

- Career-defining decisions: whether to leave a stable job, found a company, or pursue a field change that involves real sacrifice
- Major life choices with long downstream consequences — relocation, having a child, committing to a relationship, taking a sabbatical
- One-way-door decisions (per `decision_models/two_way_doors.md`) where the cost of reversal is high enough that the decision cannot be easily undone
- When present anxiety, status concerns, or social pressure are distorting your evaluation and you need a frame that cuts through them
- When the "obviously safe" choice is socially acceptable but personally feels like settling — and you want to examine that feeling rigorously rather than dismiss it

---

## When Not to Use

- Tactical operational decisions where the relevant horizon is weeks, not decades — regret minimization adds no signal when the decision window and the evaluation horizon are the same length
- Decisions involving significant harm to others, where regret-of-self is morally insufficient as a frame; these require an ethics framework, not a personal regret calculus
- When you don't yet have enough self-knowledge or life experience to predict your future regret reliably — the framework requires that your 80-year-old self can be meaningfully imagined; for very young or early-career decisions, the projection may be too speculative to be actionable
- Routine reversible decisions — if you can easily undo the choice within weeks, the overhead of the long-horizon frame is unnecessary

---

## Explanation

In 1994, Jeff Bezos was a senior vice president at D.E. Shaw, a well-regarded quantitative hedge fund in New York. He was 30 years old, well-compensated, and on a clear upward trajectory. He had an idea: an internet bookstore. The internet was growing at 2,300% per year. He wanted to leave and build it.

The conventional analysis said: too risky, give it up. But Bezos ran a different calculation. He projected himself forward to age 80 and asked: which choice would I regret more — trying and failing, or never trying at all? The answer was clear. He wouldn't regret failing. He would regret not trying. He left D.E. Shaw and founded Amazon.

The framework works by performing a specific cognitive shift: from "what should I optimize right now" to "what will I think of this moment in 50 years." That shift is not trivial. Present-tense framing loads decisions with anxiety, social signaling, loss aversion, and short-term salience. The 80-year-old frame strips most of that away. What remains is a clearer signal about values, identity, and what actually mattered.

The critical nuance is that regret minimization is not the same as risk aversion. In fact, it frequently produces the opposite conclusion. Research by Gilovich and Medvec (1995) found a consistent asymmetry in how people experience regret over time: in the short term, people regret actions (things they did that went wrong). But in the long term, people regret inactions — the chances not taken, the paths not explored — far more than they regret failed attempts. The framework's power comes from forcing access to that long-horizon regret structure before making the decision, not after.

The framework is also useful for AI-assisted decision analysis specifically because present-tense prompting produces present-tense answers. When you ask a model to evaluate a major life or career decision using standard framing, it anchors on current constraints, current probabilities, and current social norms. Regret minimization prompts force the model into a long-horizon evaluative frame, which surfaces different considerations — particularly around identity, meaning, and the non-calculable costs of playing it safe.

It fails when the decision horizon genuinely is short, when you don't yet know yourself well enough to trust the projection, or when regret-of-self is the wrong moral frame entirely.

---

## Prompt Template

```text
You are applying the Regret Minimization Framework to the following decision.

Decision: [DESCRIBE THE DECISION — what are the options, what is at stake, what is making this hard]

Context: [WHO IS MAKING THIS DECISION — relevant background, current situation, constraints, fears]

Step 1 — Project forward [N] years into the future. (Default: to age 80, or [N] years from now if a specific horizon is more meaningful for this decision.)

Describe the version of the decision-maker who is looking back. They are older, more settled, past the pressures and anxieties of the current moment. They have seen how this chapter of their life turned out. They are not in the middle of it anymore.

Step 2 — Imagine this person chose Option A: [DESCRIBE OPTION A].
What does their future self think about that choice? What did it lead to? What did they gain or lose? Do they feel regret, satisfaction, or indifference about this path? Be specific — name what they feel and why.

Step 3 — Imagine this person chose Option B: [DESCRIBE OPTION B].
Same questions. What does their future self think about that choice? What did it cost them? What did it give them? Is there regret?

Step 4 — Which choice produces more regret in the future-self frame?
Do not hedge. Identify which option the 80-year-old self looks back on with greater regret, and explain why.

Step 5 — What does this surface that present-tense analysis didn't?
Identify at least one consideration that only appeared in the long-horizon frame — something the current-moment framing was suppressing, distorting, or omitting entirely.

Step 6 — Flag any limitations of the regret frame for this specific decision.
Is there any reason the long-horizon regret calculation is unreliable here? (e.g., deep uncertainty about future values, a decision that significantly affects others)
```

---

## Input Variables

| Variable | Description | Example |
|---|---|---|
| `[DESCRIBE THE DECISION]` | The specific choice being faced, including what the real options are and why it is genuinely hard | "Stay in a well-paying engineering job at a large company vs. join a 3-person AI startup at half the salary with equity" |
| `[WHO IS MAKING THIS DECISION]` | Relevant context about the decision-maker — age, situation, what they value, what they fear | "32-year-old engineer, 6 years of industry experience, no dependents, financially stable, drawn to the startup problem but anxious about compensation drop and failure risk" |
| `[N]` | The time horizon for the projection — Bezos used age 80, but any long horizon that feels meaningful works | `80` (age) or `40` (years from now) |
| `[DESCRIBE OPTION A]` | The first option, described concretely enough that a future self could evaluate it | "Stay at current employer — stable salary, clear promotion path, minimal personal risk" |
| `[DESCRIBE OPTION B]` | The second option | "Join the startup — half salary, significant equity, high personal involvement, genuine risk of failure" |

---

## Example Input

**Decision:** Whether to leave a stable, well-compensated engineering role at a mid-sized tech company to join a 3-person AI infrastructure startup at roughly half the current salary, with meaningful equity. The startup is working on a problem the decision-maker finds genuinely important. The large company role is comfortable but feels increasingly like maintenance work.

**Context:** 34-year-old senior engineer. No dependents. Savings covering 18 months of living expenses. Strong technical skills that are in demand. Main fears: financial instability, the startup failing, having to explain the gap if returning to conventional employment. Main draw: the startup problem is genuinely interesting; the current role stopped being interesting 18 months ago.

**Projection horizon:** Age 80.

---

## Example Output

**Future Self Framing**

The 80-year-old version of this person is retired or winding down. The career is largely complete. The pressures of the current moment — salary anxiety, what colleagues think, the fear of being wrong — are decades past. From this vantage point, they are evaluating the chapters of their life.

**Option A — Stayed at the large company:**
> The future self remembers this period as professionally comfortable but personally flat. The work was competent, the pay was good, the promotions came on schedule. But there is a residue: they know they had an opportunity to work on something they cared about and passed. The question "what would have happened if I'd tried?" never fully went away. This is a low-intensity, persistent regret — not acute pain, but a chronic quiet cost.

**Option B — Joined the startup:**
> Two sub-scenarios. In the failure scenario: the startup closed after two years. The future self remembers it as one of the most alive periods of their career — they worked hard on a real problem with a small team, learned more in 18 months than in several prior years, and came out with a different understanding of what they could do. The failure itself, from age 80, registers as a formative experience, not a wound. In the success scenario, the regret calculation is obviously different. But notably, even the failure scenario produces less regret than Option A.

**Which choice produces more regret:** Option A — staying. The future-self frame reveals that the financial anxiety driving the hesitation is a present-tense problem that an 80-year-old would find small relative to the cost of the path not taken.

**What the long-horizon frame surfaces that present analysis didn't:**
The present-tense framing had weighted the financial risk heavily — a legitimate present-tense concern. But the regret frame surfaces a different cost that present-tense analysis consistently underweights: the accumulating cost of disengagement. The decision-maker has been in the disengaged state for 18 months already. The question is not just "startup or stability" but "how many more years of the disengaged state is acceptable?" The long-horizon frame makes that question visible.

**Limitations of the regret frame here:**
Low — this is a career decision primarily affecting the decision-maker, with savings to absorb downside, and enough self-knowledge at 34 to make the future-self projection reasonably reliable.

---

## Quality Checklist

- [ ] The future-self description is specific and grounded — not generic ("you'll be wiser") but concretely situated in a life that has played out
- [ ] Both options are evaluated fully in the long-horizon frame, not just the riskier one
- [ ] The output identifies a specific consideration that only appeared in the regret frame, not just restated the present-tense analysis in future-tense language
- [ ] The framework is not being used to rationalize an already-made decision — the evaluation of both options is honest, including genuine regret scenarios for the riskier path
- [ ] Limitations of the regret frame for this specific decision are explicitly noted, not omitted
- [ ] The answer to "which produces more regret" is a direct answer, not a hedge

---

## Limitations

- **Affective forecasting error:** People are systematically poor at predicting how they will feel about future events. Research in affective forecasting (Gilbert et al.) shows that people overestimate both the intensity and duration of future emotional states. An 80-year-old projection is an imaginative act, not a measurement — it can be directionally useful while being precisely wrong.
- **Rationalization risk:** The framework can be conscripted to justify an impulsive decision by dressing it in long-horizon language. "No regrets" becomes a thought-terminating phrase rather than a serious analysis. The quality checklist exists partly to catch this; genuine regret minimization requires honest evaluation of the failure scenario for the riskier path, not just the upside.
- **Self-knowledge dependency:** The projection requires that you have a reasonably stable sense of what you value and what kind of life feels meaningful to you. For early-career decisions, or decisions made during a major identity transition, the 80-year-old self may be too speculative to be reliable.
- **Wrong frame for others-affecting decisions:** When a decision significantly affects other people — particularly in relationships, family decisions, or leadership decisions — anchoring the analysis in your own personal regret is an incomplete frame. It may produce the right answer anyway, but the framework makes no provision for others' regret calculus or interests.
- **Short-horizon decisions:** The framework adds noise, not signal, when applied to decisions whose consequences resolve in weeks. The regret structure it surfaces is real and valid for long-horizon decisions; for tactical work, it is a distraction.

---

## Compatible Modules

- `decision_models/two_way_doors.md` — Use first to classify whether a decision is truly one-way before applying regret minimization. Regret minimization is most powerful on one-way-door decisions; for two-way doors, the framework's weight is less justified. These two modules are sibling Bezos frameworks — classify reversibility before applying the long-horizon regret lens.
- `decision_models/opportunity_assessment.md` — Complements regret minimization for decisions framed as opportunities: opportunity_assessment evaluates the upside/downside asymmetry and strategic fit in present-tense terms; regret minimization provides the long-horizon identity frame. Together they cover both the calculable and the non-calculable dimensions of a major decision.
- `mental_models/sunk_cost.md` — Both modules are forward-looking by design. Sunk cost analysis clears the past from the decision (don't factor in what you've already invested); regret minimization focuses the future frame (evaluate from the endpoint, not the present). Used together, they help strip decisions of backward-looking distortion on both ends.
- `analysis_modes/strategist_mode.md` — Strategist Mode provides competitive and systems-level long-horizon analysis for organizational decisions; regret minimization provides the identity-anchored long-horizon frame for personal or leadership decisions. When a decision sits at the intersection of strategy and personal commitment, pairing both modes surfaces the full range of considerations.
