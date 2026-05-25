# Constraint Mapping

**Category:** /problem_decomposition
**One-Line Description:** Identify, categorize, and prioritize every constraint on a problem — distinguishing hard constraints from soft ones and finding the binding constraint.

---

## When to Use

- When a plan feels impossible but you're not sure why
- When resource allocation decisions need to be made
- When different stakeholders have different views on what's fixed vs. flexible
- When applying Theory of Constraints to find the system bottleneck
- When you want to challenge assumptions about what "can't" be changed

---

## When Not to Use

- When there's only one obvious binding constraint — formal mapping adds overhead with no insight gain
- When constraints are already fully documented and agreed upon by all stakeholders
- When the problem is exploratory or generative and constraints haven't yet emerged
- When time pressure requires acting immediately — use a quick gut-check rather than a full inventory

---

## Explanation

Constraints are not all equal. Some are immovable (laws of physics, legal requirements, hard deadlines). Others are soft (organizational norms, inherited processes, risk tolerance). And some that appear fixed are actually just unconsidered.

Constraint mapping makes this visible by:
1. Listing all constraints
2. Classifying each as hard, soft, or assumed
3. Finding the binding constraint — the one that limits the whole system
4. Asking: which soft and assumed constraints could be relaxed, and what would that unlock?

Based on Eli Goldratt's Theory of Constraints: any system's output is limited by a single bottleneck. Improve anything other than the bottleneck and you improve nothing. Find the bottleneck; exploit it; elevate it.

---

## Prompt Template

```text
You are a constraint mapping engine.

Problem or goal: [WHAT ARE YOU TRYING TO ACHIEVE?]
Context: [RELEVANT BACKGROUND, RESOURCES, TIMELINE, TEAM]

Step 1 — Constraint Inventory
List every constraint you can identify. Include:
- Time constraints
- Resource constraints (budget, headcount, skills)
- Technical constraints
- Legal/regulatory constraints
- Organizational/cultural constraints
- External/environmental constraints

Step 2 — Classification
For each constraint, classify as:
- [HARD]: Immovable. Cannot be changed regardless of effort or resources.
- [SOFT]: Real but potentially movable with effort, negotiation, or resources.
- [ASSUMED]: Treated as a constraint but never formally verified. May not actually be fixed.

Step 3 — Binding Constraint
Which single constraint, if removed, would have the largest positive impact on achieving the goal? This is the binding constraint.

Step 4 — Leverage Analysis
For each SOFT and ASSUMED constraint:
- What would it take to relax this constraint?
- What does relaxing it unlock?
- Is the effort worth the unlock?

Step 5 — Recommendation
What should be done about the binding constraint? What ASSUMED constraints should be challenged before accepting them?
```

---

## Input Variables

| Variable | Description | Example |
|---|---|---|
| `WHAT ARE YOU TRYING TO ACHIEVE?` | The goal or desired outcome driving the analysis | "Launch a new payments feature to enterprise customers within 90 days" |
| `RELEVANT BACKGROUND, RESOURCES, TIMELINE, TEAM` | Current situation, available capacity, known limitations, and stakeholders involved | "3 engineers, no dedicated QA, PCI-DSS compliance required, existing vendor contract" |

---

## Example Input

**Problem or goal:** Launch a new payments feature to enterprise customers within 90 days.

**Context:** Engineering team of 3 (one senior, two mid-level). No dedicated QA resource. Product must be PCI-DSS compliant. Existing contract with payment processor expires in 120 days. Legal has a 4-week review queue. Budget for external help is capped at $15k.

---

## Example Output

**Step 1 — Constraint Inventory**
- 90-day launch deadline
- 3-engineer team (limited capacity)
- No dedicated QA
- PCI-DSS compliance requirement
- Legal review queue: 4 weeks
- Payment processor contract expiry: 120 days
- $15k external budget cap
- Senior engineer owns two other active projects

**Step 2 — Classification**

| Constraint | Class | Reasoning |
|---|---|---|
| 90-day deadline | SOFT | Set by sales, not contractual — could be negotiated |
| PCI-DSS compliance | HARD | Legal/regulatory; non-negotiable |
| Legal 4-week queue | SOFT | Internal process; queue could be prioritized |
| $15k external budget | ASSUMED | Set by finance last quarter; may be revisitable for strategic launch |
| Senior eng. split focus | SOFT | Project prioritization decision by management |

**Step 3 — Binding Constraint**
Legal review queue (4 weeks). Even if everything else were resolved, the legal queue alone consumes 44% of the 90-day window and blocks final sign-off. All other work would have to wait downstream of this.

**Step 4 — Leverage Analysis**
- Legal queue [SOFT]: Escalate to VP level to request prioritization. Unlock: unblocks the entire launch timeline. Effort: one meeting. Worth it: yes.
- Senior eng. split [SOFT]: Negotiate with other project stakeholders to defer non-critical work for 6 weeks. Unlock: doubles senior capacity. Effort: moderate. Worth it: likely yes.
- $15k budget [ASSUMED]: Re-open with finance. Even $10k additional could fund contract QA for 3 weeks. Unlock: removes QA bottleneck. Effort: low. Worth it: high.

**Step 5 — Recommendation**
Immediately escalate legal review queue prioritization — this is the binding constraint. Simultaneously challenge the $15k budget assumption and negotiate the senior engineer's split focus. Do not start optimizing team velocity or technical architecture until the legal path is unblocked.

---

## Quality Checklist

- [ ] Every constraint category was considered — including organizational and assumed constraints, not just technical and resource ones
- [ ] Each constraint has an explicit classification (HARD / SOFT / ASSUMED) with a brief rationale
- [ ] Exactly one binding constraint is identified; if multiple are claimed, the analysis needs refinement
- [ ] Every SOFT and ASSUMED constraint has a concrete relaxation pathway and a cost/unlock estimate
- [ ] ASSUMED constraints are flagged for rapid validation before being accepted as real
- [ ] The recommendation prioritizes the binding constraint over easier-to-fix peripheral constraints

---

## Limitations

- Constraint classification requires honest assessment — teams frequently misclassify political constraints as hard constraints
- The binding constraint changes after you address it — run this analysis iteratively
- "Assumed" constraints that are actually hard will waste time if not validated quickly

---

## Compatible Modules

- **`/problem_decomposition/issue_tree.md`** — Use an issue tree first to identify which sub-problem to run constraint mapping on; constraint mapping works best when the problem scope is already bounded
- **`/decision_making/prioritization_matrix.md`** — Score leverage actions from Step 4 against effort and impact to decide which constraints to attack first
- **`/planning/resource_allocation.md`** — After identifying soft resource constraints, use resource allocation to model reallocation scenarios
- **`/reasoning/assumption_audit.md`** — Pair with assumption audit to systematically validate every ASSUMED constraint before accepting it as real
