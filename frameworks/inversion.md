# Inversion

**Category:** /frameworks  
**One-Line Description:** Solve problems by reasoning backwards from failure — ask what would guarantee the worst outcome, then avoid it.

---

## When to Use

- When you're stuck on how to achieve a goal and need a new angle
- When planning a project and wanting to stress-test it before execution
- When diagnosing why something failed
- When a team is overconfident about a plan
- When you want to surface risks that forward-planning misses

---

## When Not to Use

- When you need motivation or momentum — exhaustive failure-mode mapping can generate paralysis rather than action
- When the situation calls for rapid prototyping and learning from real feedback is faster than pre-mortem analysis
- When the plan is already failure-aware and the team needs a constructive path forward, not more risk enumeration
- When stakes are low enough that the cost of thorough inversion exceeds the cost of simply trying and adjusting

---

## Explanation

Inversion is a thinking technique popularized by Charlie Munger, who attributed it to the German mathematician Carl Jacobi: *"Invert, always invert."* The core idea is that many problems are easier to solve backwards than forwards.

Instead of asking "how do I succeed?" you ask "how would I guarantee failure?" This reframing surfaces obstacles, failure modes, and overlooked risks that optimistic forward-planning systematically misses. Once you know what guarantees failure, you know what to avoid — and avoidance is often more tractable than direct pursuit.

In AI contexts, inversion is a powerful complement to optimistic planning outputs. It acts as a natural adversarial layer — asking the model to steelman the case for failure rather than success.

**Structure:**
1. State the desired outcome
2. Ask: what would guarantee we fail to achieve this?
3. Generate a comprehensive list of failure conditions
4. For each: assess likelihood and severity
5. Invert the list — these are your must-avoid conditions
6. Build your plan around eliminating or mitigating them

---

## Prompt Template

```text
You are an inversion reasoning engine.

Desired outcome: [STATE WHAT YOU ARE TRYING TO ACHIEVE]

Step 1 — Invert: what actions, decisions, or conditions would *guarantee* this outcome fails? Be comprehensive and specific. Aim for at least 10 failure modes.

Step 2 — For each failure mode, rate it:
- Likelihood: [LOW / MEDIUM / HIGH]
- Severity if it occurs: [LOW / MEDIUM / HIGH / FATAL]

Step 3 — Identify the top 3 failure modes (highest combined likelihood + severity).

Step 4 — For each top failure mode, describe what a plan that specifically avoids this would look like.

Step 5 — Produce a summary: "To succeed at [GOAL], the most important things to avoid are..."

Be honest. Do not soften failure modes. The goal is maximum useful pessimism.
```

---

## Input Variables

- `[STATE WHAT YOU ARE TRYING TO ACHIEVE]` — The specific goal or outcome you want to protect; the more concrete and scoped, the more actionable the failure modes will be
- `[GOAL]` — A short label for the goal, used verbatim in the Step 5 summary sentence; typically a compressed restatement of the desired outcome

---

## Example Input

```
Desired outcome: Launch a successful developer tool that reaches 1,000 active weekly users within six months.
```

---

## Example Output

*Input:* "Launch a successful developer tool."

*Top failure modes:*
> 1. Building for the wrong user — assuming developer = all developers. HIGH likelihood, HIGH severity.
> 2. No distribution strategy before launch. HIGH / HIGH.
> 3. Tooling solves a problem developers already solved themselves. MEDIUM / FATAL.

*Summary:*
> To succeed, avoid: launching without 50+ engaged beta users already using it, launching without a specific ICP defined, and building a solution to a problem that has existing workarounds developers are happy with.

---

## Quality Checklist

- The failure mode list reaches at least 10 items — fewer suggests the model optimized for comfort rather than coverage
- Every failure mode is specific to the stated goal, not a generic project risk that would apply to anything
- Likelihood and severity ratings are justified, not just asserted — look for brief reasoning alongside each rating
- The top 3 failure modes are genuinely distinct from each other (not variations of the same root cause)
- The Step 5 summary names concrete, avoidable behaviors — not vague warnings like "lack of focus"
- The output is honest rather than diplomatic; failure modes should sting slightly if they're relevant

---

## Limitations

- Can produce paralysis if not balanced with constructive planning
- Works best when combined with a forward-planning framework (pair with `opportunity_assessment.md`)
- Model may generate generic failure modes — push for specificity to your context

---

## Compatible Modules

- `frameworks/first_principles.md` — use first principles to rebuild the plan after inversion exposes which assumptions are load-bearing failure risks
- `decision_models/opportunity_assessment.md` — the natural forward-planning counterpart; run inversion after scoring an opportunity to pressure-test the upside case
- `critique_loops/pre_mortem.md` — a narrative-form complement that imagines the failure as already having happened, generating failure modes through storytelling rather than enumeration
