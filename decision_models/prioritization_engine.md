# Prioritization Engine

**Category:** /decision_models

**One-Line Description:** A structured multi-criteria scoring system for ranking competing options, tasks, or initiatives by impact, effort, urgency, and strategic fit.

---

## When to Use

- When choosing between multiple competing initiatives or features
- When a backlog needs to be ordered and you want defensible reasoning
- When a team disagrees on what matters most
- When you need to say no to something and want structured justification
- When quarterly planning requires choosing between 10 things you can only do 3 of

---

## When Not to Use

- When options aren't truly comparable across the criteria — use `opportunity_assessment.md` instead, which handles qualitatively different types of opportunities
- When only one option exists and the real decision is whether to pursue it at all — use `opportunity_assessment.md` or `risk_analysis.md`
- When the decision requires deep ethical or values-based judgment that numeric scoring would obscure rather than clarify
- When you have fewer than two concrete options — this engine ranks; it does not generate ideas or surface overlooked alternatives

---

## Explanation

Prioritization is one of the highest-leverage cognitive tasks in any organization, and it's one of the easiest to do poorly. Most prioritization collapses into: loudest voice wins, most recent request wins, or gut feel. The Prioritization Engine replaces these with explicit, comparable scoring.

The framework scores each option across four dimensions:
- **Impact:** How much value does this create if successful?
- **Effort:** How costly is this to execute (time, resources, complexity)?
- **Urgency:** How time-sensitive is this? What is the cost of delay?
- **Strategic fit:** How aligned is this with core goals and direction?

Each dimension is scored 1–10. A final weighted score is computed. The weights can be adjusted based on organizational context (e.g., an early-stage startup might weight impact and strategic fit more heavily; an execution-focused team might weight effort more).

This is not a replacement for judgment — it's a structure for making judgment explicit and comparable.

---

## Prompt Template

```text
You are a prioritization engine. Your job is to produce a defensible, scored ranking of the options below.

Options to prioritize:
[LIST EACH OPTION — one per line, with a one-sentence description]

Scoring criteria (rate each option 1–10):
- Impact: How much value does this create if it succeeds? (1 = marginal, 10 = transformative)
- Effort: How hard is this to execute? (1 = very hard/costly, 10 = easy/cheap — note: inverted so higher = better)
- Urgency: How time-sensitive is this? (1 = no urgency, 10 = must act now)
- Strategic fit: How aligned is this with [STATE CORE GOALS/DIRECTION]? (1 = tangential, 10 = core)

Weights (adjust if needed, must sum to 100):
- Impact: 35%
- Effort: 25%
- Urgency: 20%
- Strategic fit: 20%

Instructions:
1. Score each option across all four criteria
2. Calculate the weighted score
3. Rank options from highest to lowest weighted score
4. For the top 3: write a one-sentence justification
5. For the bottom item: write one sentence explaining why it ranked lowest
6. Flag any option that scored extremely low on strategic fit regardless of overall score — these may be traps

Output as a table, then the justifications.
```

---

## Input Variables

- **[LIST EACH OPTION]** — The set of competing items to be ranked. Each entry should be one line with a short, unambiguous name and a one-sentence description of what it is and what success looks like. Minimum two options; no practical upper limit, though beyond 12 the table becomes unwieldy.
- **[STATE CORE GOALS/DIRECTION]** — A brief statement (one to three sentences) of the team's or organization's current strategic priorities. This anchors the "Strategic fit" dimension. Example: "We are focused on retaining enterprise customers and expanding into the healthcare vertical in Q3."

---

## Example Input

**Options to prioritize:**
- Revamp onboarding flow — Redesign the first-run experience to reduce 7-day churn by 20%
- Build Salesforce integration — Allow CRM data to sync bidirectionally with the platform
- Fix mobile navigation bugs — Resolve 14 open tickets causing crashes on iOS 17
- Launch referral program — Enable users to invite colleagues for shared account credits
- Add usage analytics dashboard — Give admins a view of team-level feature adoption

**Core goals/direction:** Reduce churn among mid-market customers and accelerate enterprise sales cycles in Q3.

**Weights used:** Impact 35%, Effort 25%, Urgency 20%, Strategic fit 20%

---

## Example Output

| Option | Impact | Effort | Urgency | Strategic Fit | Weighted Score |
|---|---|---|---|---|---|
| Fix mobile navigation bugs | 7 | 8 | 9 | 6 | 7.45 |
| Revamp onboarding flow | 9 | 5 | 8 | 8 | 7.80 |
| Build Salesforce integration | 8 | 4 | 7 | 9 | 7.25 |
| Launch referral program | 6 | 7 | 4 | 5 | 5.65 |
| Add usage analytics dashboard | 7 | 6 | 5 | 7 | 6.40 |

**Ranked (highest to lowest):**
1. Revamp onboarding flow — 7.80
2. Fix mobile navigation bugs — 7.45
3. Build Salesforce integration — 7.25
4. Add usage analytics dashboard — 6.40
5. Launch referral program — 5.65

**Justifications (top 3):**
1. **Revamp onboarding flow:** Directly attacks churn — the primary Q3 goal — and a strong impact score justifies the higher effort.
2. **Fix mobile navigation bugs:** Highest urgency of any item; open crashes create immediate trust damage with users already in the funnel.
3. **Build Salesforce integration:** Strong strategic fit for enterprise sales cycles, though moderate effort means resourcing needs to be confirmed before committing.

**Bottom item:**
**Launch referral program:** Scored lowest because it is low urgency, tangential to stated Q3 goals, and delivers value only after critical retention problems are solved.

**Strategic fit flag:** None of the options scored below 5 on strategic fit, so no traps identified.

---

## Quality Checklist

- [ ] Every option has a one-sentence description that makes its scope unambiguous — vague labels ("improve UX") will produce unreliable scores
- [ ] The core goals/direction statement is current and agreed upon before scoring begins, not retrofitted to justify a preferred answer
- [ ] The Effort dimension is being scored correctly (inverted: 10 = easy/cheap) — this is the most common input error
- [ ] Weights have been consciously set for this context; the defaults (35/25/20/20) have been questioned rather than accepted blindly
- [ ] Any item flagged for low strategic fit has been explicitly discussed — a high overall score on a low-fit item is a warning sign, not a green light
- [ ] The final ranking has been sense-checked against experienced judgment; if the output feels obviously wrong, check scores before overriding

---

## Limitations

- Scores are only as good as the scorer's understanding of each dimension
- Gaming is possible — weight transparency helps prevent it
- Not suitable for decisions that are genuinely non-comparable across criteria (use `opportunity_assessment.md` instead)

---

## Compatible Modules

- `opportunity_assessment.md` — Use upstream when you need to decide whether individual options are worth including in the prioritization pool at all, or when options are too qualitatively different to score on the same rubric
- `risk_analysis.md` — Run on the top-ranked item before committing resources; a high priority score does not mean low risk
- `decision_matrix.md` — Alternative framing when criteria weights are highly contested and you need a facilitated group process rather than a single-analyst output
- `quarterly_planning_sprint.md` — Wraps prioritization into a full planning workflow with stakeholder alignment and OKR mapping
