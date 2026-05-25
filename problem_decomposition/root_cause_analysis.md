# Root Cause Analysis

**Category:** /problem_decomposition
**One-Line Description:** Trace a problem backward through its causal chain to find the underlying root cause — not just the proximate cause or symptom.

---

## When to Use

- When the same problem keeps recurring despite fixes
- When a fix made things worse
- When diagnosing a failure after an incident
- When a team is disagreeing about the cause of a problem
- When you need to present the cause of a failure to stakeholders

---

## When Not to Use

- For one-off anomalies that won't recur — RCA cost exceeds the prevention value

---

## Explanation

Root cause analysis (RCA) is the practice of distinguishing between symptoms, proximate causes, and root causes. Most problem-solving stops at the proximate cause — the immediate thing that went wrong. Root cause analysis keeps going: "why did that happen?" until it reaches a cause that, if addressed, would prevent recurrence.

The most commonly used technique is the 5 Whys: ask "why?" repeatedly until you reach a root cause. In practice, problems have multiple causal chains, and a complete RCA maps the full causal structure using a fishbone (Ishikawa) diagram or fault tree approach.

Key distinction:
- **Symptom:** what you observe (e.g., customer churn increased)
- **Proximate cause:** the immediate trigger (e.g., a bug in the onboarding flow)
- **Root cause:** the underlying condition that enabled the proximate cause (e.g., no testing process for onboarding changes)

Fix only the symptom: problem recurs. Fix only the proximate cause: a different proximate cause produces the same symptom. Fix the root cause: the system improves.

---

## Prompt Template

```text
You are a root cause analyst. Do not stop at symptoms or proximate causes.

Problem statement: [DESCRIBE THE PROBLEM — WHAT HAPPENED, WHEN, AND WHO WAS AFFECTED]
Context: [RELEVANT BACKGROUND, SYSTEM, TEAM, OR ENVIRONMENT]

Step 1 — Symptom Statement
Restate the problem as an observable symptom: "We observed [X]."

Step 2 — Proximate Cause
What was the immediate, direct trigger? The last thing that caused the symptom.

Step 3 — The 5 Whys
Starting from the proximate cause, ask "why did this happen?" at least 5 times.
At each level: [LEVEL] Why: [ANSWER]
Stop when you reach a root cause — something systemic, a policy, a missing process, a structural failure.

Step 4 — Causal Tree (if multiple causes)
Are there multiple contributing causes at any level? Map them — a problem often has 2–3 converging causal chains.

Step 5 — Root Cause Statement
State the root cause(s) clearly: "The root cause is [X]. This is a root cause because addressing it would prevent [SYMPTOM] from occurring again."

Step 6 — Recommended Fixes
For each root cause: what systemic change would prevent recurrence?
For the proximate cause: what immediate fix is needed now?

Do not conflate proximate and root causes. Push until you reach something structural.
```

---

## Input Variables

| Variable | Description | Example |
|---|---|---|
| `DESCRIBE THE PROBLEM` | What happened, when it occurred, and who was affected | "Deployment pipeline failed on 2026-05-20; all production pushes blocked for 4 hours" |
| `RELEVANT BACKGROUND` | System context, team structure, environment, or recent changes | "Monorepo, 3-engineer team, CI migrated to new provider two weeks prior" |

---

## Example Input

**Problem statement:** Customer-facing checkout page threw 500 errors for 40 minutes on the evening of 2026-05-18, affecting approximately 1,200 users and resulting in an estimated $8,000 in lost transactions.

**Context:** E-commerce platform, Node.js backend, PostgreSQL database. A routine dependency update was deployed at 17:45 that day.

---

## Example Output

**Step 1 — Symptom Statement**
We observed a 500 error rate of 94% on the /checkout endpoint between 17:52 and 18:32 on 2026-05-18.

**Step 2 — Proximate Cause**
A breaking change in the `pg` database client library (v8.11 → v9.0) altered the connection pool API, causing all database calls to throw unhandled exceptions.

**Step 3 — The 5 Whys**
1. Why did checkout fail? — Database client threw unhandled exceptions on every query.
2. Why did the client throw? — The `pool.connect()` API signature changed in the major version bump.
3. Why was a major version deployed without catching the break? — The dependency update was automated; no integration tests cover the database client directly.
4. Why are there no integration tests for the database client? — Integration test suite was scoped to business logic only; infrastructure dependencies were assumed stable.
5. Why was that assumption never revisited? — No policy requires reviewing test coverage when dependencies are upgraded.

**Step 5 — Root Cause Statement**
The root cause is the absence of a dependency-upgrade review policy that mandates integration test coverage for infrastructure-layer dependencies. Addressing this would prevent a similar silent breaking change from reaching production undetected.

**Step 6 — Recommended Fixes**
- Root cause fix: Introduce a lightweight upgrade checklist; require at least one integration test per external infrastructure dependency before automated upgrades are merged.
- Proximate fix: Pin `pg` to v8.11, add a regression test for the connection pool call signature, then re-evaluate the v9 upgrade.

---

## Quality Checklist

- The output distinguishes symptom, proximate cause, and root cause — none are conflated
- The 5 Whys chain reaches something structural (a policy gap, missing process, or organizational condition), not just another technical artifact
- If multiple causal chains exist, all are mapped rather than selecting one arbitrarily
- Each recommended fix is paired to the specific cause level it addresses (root vs. proximate)
- The root cause statement includes a falsifiability test: "addressing it would prevent [symptom] from recurring"
- The analysis avoids assigning blame to individuals; causes are framed as systemic conditions

---

## Limitations

- 5 Whys can oversimplify complex problems with multiple interacting causes — use the causal tree structure for complex failures
- Root causes often involve organizational, cultural, or process issues that are harder to fix than technical ones
- The "root" is relative — every root cause has a deeper cause. Stop when you reach something actionable.

---

## Compatible Modules

- `/problem_decomposition/scope_decomposition` — Use after RCA to decompose the remediation work into sized, sequenced tasks
- `/problem_decomposition/problem_statement` — Use before RCA to sharpen the problem description fed into the analysis
- `/decision_making/options_analysis` — Use after identifying root cause fixes to evaluate competing remediation approaches
- `/reflection/post_mortem` — RCA is the analytical core of a post-mortem; pair with this module to produce a stakeholder-ready incident report
