# Issue Tree

**Category:** /problem_decomposition
**One-Line Description:** Break a complex problem into a mutually exclusive, collectively exhaustive (MECE) hierarchy of sub-issues to isolate root causes and solvable components.

---

## When to Use

- When a problem feels overwhelming or undefined
- When a team is solving symptoms rather than causes
- When different stakeholders describe the same problem differently
- When a consulting-style structured analysis is needed
- When you need to delegate parts of a problem to different workstreams

---

## When Not to Use

- For creative or interpersonal problems that don't decompose cleanly into MECE branches
- When the problem is already well-scoped and a single clear solution path is obvious
- When speed matters more than structural rigor — rough intuition may outperform formal decomposition
- When stakeholder alignment on the framing is still missing — build shared understanding first

---

## Explanation

The issue tree is a structured decomposition technique developed in management consulting (McKinsey, Bain, BCG) and widely applied in product, engineering, and strategy contexts. The goal is MECE: Mutually Exclusive (no overlap) and Collectively Exhaustive (nothing missing).

A well-formed issue tree:
1. States the root problem clearly at the top
2. Breaks it into 2–5 major branches (the "so what?" level)
3. Decomposes each branch further until you reach actionable, resolvable leaf nodes
4. Ensures no branch is a subset of another (mutually exclusive)
5. Ensures the branches together fully describe the problem (collectively exhaustive)

The output of an issue tree is not a solution — it's a map of where to look for solutions.

---

## Prompt Template

```text
You are an issue tree builder. Use MECE logic — every branch must be mutually exclusive and the set of branches must be collectively exhaustive.

Problem to decompose: [STATE THE CORE PROBLEM CLEARLY]
Context: [RELEVANT BACKGROUND]

Build a 3-level issue tree:

Level 1 — Root Problem
[Restate the problem as a clear question: "Why is X happening?" or "How do we achieve Y?"]

Level 2 — Major Branches (2–5)
Break the root problem into major, non-overlapping categories. For each branch, write:
- Branch name
- The specific question this branch answers
- Why it is a genuine sub-component of the root problem

Level 3 — Sub-Issues (2–4 per branch)
For each Level 2 branch, decompose into specific, investigable sub-issues. Each sub-issue should be:
- A specific question that can be answered with evidence
- Actionable — someone could investigate this
- Not overlapping with sub-issues in other branches

MECE Check:
- Do any branches overlap? If yes, restructure.
- Are there important aspects of the problem not covered? If yes, add a branch.

Output: a formatted tree structure, then a list of the 5 most important leaf-level questions to investigate first.
```

---

## Input Variables

| Variable | Description | Example |
|---|---|---|
| `STATE THE CORE PROBLEM CLEARLY` | A concise, unambiguous statement of the problem being decomposed | "Customer churn rate increased 18% over the past two quarters" |
| `RELEVANT BACKGROUND` | Context about the domain, constraints, stakeholders, and known information | "B2B SaaS product, mid-market segment, recent pricing change" |

---

## Example Input

**Problem to decompose:** Customer churn rate increased 18% over the past two quarters.

**Context:** B2B SaaS, mid-market segment (~200–1000 seat accounts). A pricing change was rolled out six months ago. Support ticket volume is up 30%. No major product changes shipped.

---

## Example Output

**Level 1 — Root Problem**
Why has customer churn increased 18% over the past two quarters?

**Level 2 — Major Branches**
1. Product-fit degradation — Are customers getting less value from the product?
2. Pricing & perceived value — Did the pricing change shift the cost/value equation unfavorably?
3. Competitive displacement — Are customers leaving for a specific competitor?
4. Relationship & support quality — Has the post-sale customer experience deteriorated?

**Level 3 — Sub-Issues (Branch 2: Pricing)**
- Did the price increase exceed willingness-to-pay for the mid-market segment?
- Were affected customers given sufficient notice and justification?
- Did churn concentrate in cohorts most affected by the pricing change?
- Do churned accounts cite pricing in exit interviews?

**Top 5 leaf questions to investigate first:**
1. Do churned accounts cite pricing in exit interviews?
2. Did churn concentrate in cohorts most affected by the pricing change?
3. Has NPS or CSAT dropped in the mid-market segment since pricing change?
4. Are churned customers migrating to a specific named competitor?
5. Has time-to-resolution on support tickets increased in the past six months?

---

## Quality Checklist

- [ ] The root problem is stated as a clear, answerable question — not a symptom or a desired outcome
- [ ] Every Level 2 branch is genuinely distinct; no branch is a subset or restatement of another
- [ ] Branches collectively cover the full problem space — no major causal category is missing
- [ ] Every leaf node is actionable: a person could investigate it and return with evidence
- [ ] The MECE check was explicitly run and restructuring was done where branches overlapped
- [ ] The top investigative questions are prioritized by expected impact, not ease of access

---

## Limitations

- MECE structure can be too rigid for genuinely complex, interconnected problems — treat it as a starting structure, not a final map
- The quality of the tree depends on how well the root problem is framed — invest time in Level 1
- Some problems don't decompose cleanly — this framework works best for diagnostic and analytical problems, less well for creative or interpersonal ones

---

## Compatible Modules

- **`/problem_decomposition/constraint_mapping.md`** — After the issue tree identifies which branches to prioritize, use constraint mapping to surface what limits progress on each branch
- **`/problem_decomposition/five_whys.md`** — Apply five-whys drilling to individual leaf nodes to reach root causes once the tree has narrowed the search space
- **`/synthesis/hypothesis_generation.md`** — Convert leaf-level questions from the issue tree into testable hypotheses for structured investigation
- **`/decision_making/prioritization_matrix.md`** — Score and rank the leaf-level questions by investigative urgency and potential impact
