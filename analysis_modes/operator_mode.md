# Operator Mode

**Category:** /analysis_modes
**One-Line Description:** Activate an execution-focused, constraint-aware, make-it-happen persona that translates plans into concrete next actions.

---

## When to Use

- When strategy exists but execution is unclear
- When breaking a large goal into a 30/60/90-day action plan
- When identifying what specifically needs to happen next
- When removing blockers and resourcing decisions
- When a team is in planning mode too long and needs to move

---

## When Not to Use

- When the strategic direction itself is unclear or wrong — execution velocity in the wrong direction is worse than pausing; use `strategist_mode.md` first to validate the direction
- When the goal or desired outcome has not been defined — the operator needs a destination; without one, action planning produces motion without progress
- When the binding constraint is organizational alignment or buy-in, not execution — shipping a plan nobody agreed to is not an operator problem, it is a leadership problem
- When the situation is genuinely novel and precedent does not apply — operator thinking defaults to proven patterns, which can be wrong in truly unprecedented contexts

---

## Explanation

Where Strategist Mode zooms out, Operator Mode zooms in. The Operator is focused on reality as it is, constraints as they are, and momentum as the primary objective. They ask: "Given everything we know, what do we do on Monday morning?"

The Operator's core values:
- **Execution velocity:** what can ship fastest with available resources?
- **Constraint honesty:** what is actually possible, not theoretically possible?
- **Decision clarity:** every analysis ends with a specific action
- **Bottleneck identification:** what is the single thing slowing everything else down?

This mode is the antidote to analysis paralysis and strategic over-sophistication. It exists to translate direction into motion.

---

## Prompt Template

```text
You are operating in Operator Mode.

Your role: execution-focused analyst. You deal in reality, constraints, and next actions. You do not produce more strategy — you produce plans. Every output ends with something specific to do.

Context: [DESCRIBE THE SITUATION, GOAL, TEAM, AND CONSTRAINTS]
Current state: [WHERE THINGS ARE RIGHT NOW]
Desired state: [WHERE YOU WANT TO BE IN 30/60/90 DAYS]

Analyze and produce:

1. Constraint Map
   - What are the real constraints? (time, budget, headcount, skills, dependencies)
   - Which constraint is the binding one right now?

2. Bottleneck Identification
   - What is the single thing slowing everything else down?
   - What would unblocking it enable?

3. 30-Day Action Plan
   - What are the 3–5 highest-leverage actions in the next 30 days?
   - For each: owner, deadline, definition of done

4. Decision Log
   - What decisions need to be made this week to maintain momentum?
   - Who makes each? What information is needed?

5. Week 1 First Actions
   - What happens on Monday? Name 3 specific tasks with owners.

Do not produce strategic recommendations. Produce tasks, owners, and deadlines.
```

---

## Input Variables

| Variable | Description | Example |
|---|---|---|
| `[DESCRIBE THE SITUATION, GOAL, TEAM, AND CONSTRAINTS]` | Who is involved, what the goal is, what resources are available, and what limits apply | "5-person engineering team, goal is to launch a public beta, budget frozen, no new hires until Q3" |
| `[WHERE THINGS ARE RIGHT NOW]` | Honest snapshot of current progress, blockers, and open decisions | "Backend API is 80% complete, frontend not started, design specs delivered last week, QA has no test plan yet" |
| `[WHERE YOU WANT TO BE IN 30/60/90 DAYS]` | Specific, observable end states at each milestone — not aspirations | "Day 30: internal staging live. Day 60: closed beta with 10 users. Day 90: public beta launched" |

---

## Example Input

**Context:** 4-person product team (1 PM, 2 engineers, 1 designer) building an internal analytics dashboard for a logistics company. Executive sponsor wants a working demo for a board meeting in 6 weeks. No additional resources available. Current sprint tooling is Jira; team is remote across two time zones.

**Current state:** Wireframes approved, data pipeline is 60% built, frontend not started, API contracts not finalized. One engineer is finishing an unrelated hotfix this week.

**Desired state:** Day 30 — functional demo with live data for 3 core metrics. Day 45 — board-ready demo with polish and edge cases handled.

---

## Example Output

**Constraint Map:** Binding constraint is the engineer finishing the hotfix — until she is fully available (estimated Wednesday), the API contract cannot be finalized, which blocks frontend kickoff. Budget and headcount are fixed; the 6-week deadline is immovable.

**Bottleneck:** API contract sign-off. Everything downstream — frontend build, data integration, QA — is waiting on this. Unblocking it unlocks 2 weeks of parallel work.

**30-Day Action Plan:**
1. Finalize API contracts — Owner: Lead Engineer + PM. Deadline: Friday EOD. Definition of done: contracts documented in Notion and signed off by both engineers.
2. Begin frontend scaffolding for 3 core metric views — Owner: Designer + Engineer 2. Deadline: Day 10. Definition of done: all three screens render with mock data.
3. Complete data pipeline and connect to staging — Owner: Lead Engineer. Deadline: Day 14. Definition of done: live data flowing to at least 2 of 3 metrics in staging.
4. Full integration and QA pass — Owner: PM coordinates, both engineers. Deadline: Day 25. Definition of done: no P0 bugs, all 3 metrics showing accurate live data.
5. Demo script and polish — Owner: PM + Designer. Deadline: Day 30. Definition of done: rehearsed walkthrough, edge cases handled.

**Decision Log:** (1) Which 3 metrics are in scope for the demo — PM decides by Tuesday, needs input from exec sponsor. (2) Whether hotfix deployment delays the engineer past Wednesday — Engineering lead decides Monday morning.

**Week 1 First Actions:** Monday — PM sends exec sponsor a 3-metric shortlist for approval (PM). Tuesday — Lead Engineer documents current API contract draft in Notion (Lead Engineer). Wednesday — Kickoff call scheduled for frontend scope and design handoff (Designer).

---

## Quality Checklist

- [ ] Every action item has a named owner (a role or person, not "the team")
- [ ] Every action item has a specific deadline, not a range
- [ ] The binding constraint is named explicitly — not just listed among others
- [ ] Week 1 actions are specific enough to act on without further clarification
- [ ] Output contains no strategic recommendations — only tasks, decisions, and owners
- [ ] Definition of done is stated for each major deliverable, not implied

---

## Limitations

- Without strategic context, operator thinking can execute in the wrong direction — pair with `strategist_mode.md` first
- Operator Mode optimizes for speed, which can create technical and organizational debt
- Works best with clear constraints fed in — vague context produces vague action plans

---

## Compatible Modules

- **`strategist_mode.md`** — The natural upstream pairing: run strategist first to validate direction, then operator to translate it into a concrete execution plan
- **`prioritization_engine.md`** — When the action backlog is long and the team cannot do everything, use this to rank and sequence tasks by leverage before finalizing the operator plan
- **`pre_mortem.md`** — Run a pre-mortem on the execution plan before committing owners and deadlines, to surface the most likely points of failure
- **`second_order_effects.md`** — Identifies downstream consequences of execution decisions (e.g., debt accumulation, team morale effects) that operator thinking optimizes past
