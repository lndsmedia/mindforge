# Scope Decomposition

**Category:** /problem_decomposition
**One-Line Description:** Break a large, ambiguous scope into clearly bounded, sequenced, and sized work units that can be independently estimated and executed.

---

## When to Use

- At the start of a large project before estimation
- When a project is running long and the original scope is unclear
- When scope creep is a problem
- When different team members have different understandings of what's in scope
- When breaking an initiative into phases or milestones

---

## When Not to Use

- For genuinely exploratory R&D work where the scope is meant to evolve as you learn

---

## Explanation

Scope decomposition is the practice of taking an ambiguous large piece of work and breaking it into components that are:
- Clearly bounded (you know when it's done)
- Independently executable (can be worked on without completing another piece first, or dependencies are explicit)
- Appropriately sized (small enough to estimate, large enough to be meaningful)

The typical failure mode: teams begin execution with an underspecified scope, hit the first edge case, and then discover that the "obviously defined" scope was actually ambiguous. Scope decomposition forces that ambiguity to surface before execution.

Outputs of this framework:
- A work breakdown structure (WBS): hierarchical decomposition of scope
- A scope boundary document: what's in, what's out, what's deferred
- A dependency map: what must be done before what

---

## Prompt Template

```text
You are a scope decomposition engine.

Initiative: [DESCRIBE THE PROJECT OR FEATURE AT A HIGH LEVEL]
Goal: [WHAT DOES SUCCESS LOOK LIKE?]
Constraints: [TIMELINE, TEAM SIZE, TECH STACK, OR OTHER CONSTRAINTS]

Step 1 — Scope Boundary
Define what is IN scope and OUT of scope for this initiative. For anything ambiguous, make a decision and state it explicitly.

Step 2 — Work Breakdown
Decompose the in-scope work into a 3-level hierarchy:
- Level 1: Major components (3–7 categories)
- Level 2: Sub-components within each (2–5 per category)
- Level 3: Specific, atomic work items (tasks that can be estimated in hours or days)

Step 3 — Sizing
For each Level 3 item, estimate:
- Size: [XS / S / M / L / XL]
- Rough effort: [hours or days]

Step 4 — Dependency Map
Identify dependencies: which items must be completed before others can start?
Flag any critical path items — those where delay blocks everything else.

Step 5 — Phasing
Given the constraints, propose a phased delivery plan:
- Phase 1 (MVP): What is the minimum that delivers value?
- Phase 2: What comes next?
- Deferred: What is being intentionally left for later?

Output the work breakdown as a structured list, then the dependency map, then the phasing plan.
```

---

## Input Variables

| Variable | Description | Example |
|---|---|---|
| `DESCRIBE THE PROJECT OR FEATURE` | High-level narrative of the initiative | "Rebuild the user authentication system to support SSO and MFA" |
| `WHAT DOES SUCCESS LOOK LIKE?` | Measurable or observable definition of done | "All users can log in via company SSO; MFA enrollment rate ≥ 80% within 30 days of launch" |
| `TIMELINE, TEAM SIZE, TECH STACK, OR OTHER CONSTRAINTS` | Concrete constraints that bound phasing and sizing decisions | "8 weeks, 2 engineers, React frontend + Django backend, must not break existing session tokens" |

---

## Example Input

**Initiative:** Add an in-app notification center to the SaaS dashboard — users currently receive notifications only by email.

**Goal:** Users can view, filter, and dismiss notifications inside the app; unread count is visible in the nav bar; email volume drops by at least 30%.

**Constraints:** 6-week delivery window, 1 frontend engineer + 1 backend engineer, existing REST API, no mobile app scope.

---

## Example Output

**Step 1 — Scope Boundary**
- IN: notification creation API, notification storage, read/unread state, in-app notification feed UI, unread badge in nav, user preference to opt out of email for notified events.
- OUT: push notifications, mobile, bulk notification management (admin side), notification categories/tagging (deferred).
- Decision: Real-time delivery via polling (not WebSockets) to stay within timeline.

**Step 2 — Work Breakdown (summary)**
1. Backend — Data model & API
   - 1.1 Notification schema and migrations (S, 4h)
   - 1.2 Create/list/mark-read endpoints (M, 1d)
   - 1.3 Trigger hooks from existing event emitters (M, 1d)
2. Frontend — Notification feed
   - 2.1 Feed panel component (M, 1d)
   - 2.2 Unread badge in nav bar (XS, 2h)
   - 2.3 Mark-read and dismiss interactions (S, 4h)
3. Polling & state
   - 3.1 Client-side polling service (S, 4h)
   - 3.2 Optimistic UI updates (S, 4h)
4. Email suppression
   - 4.1 User preference toggle (S, 4h)
   - 4.2 Email send conditional on preference (S, 3h)

**Step 4 — Dependency Map**
- 1.2 must precede 2.1, 3.1, 4.2
- 1.3 must precede any end-to-end testing
- Critical path: 1.1 → 1.2 → 2.1 → 3.1 → integration QA

**Step 5 — Phasing**
- Phase 1 (MVP, weeks 1–4): Items 1.1, 1.2, 1.3, 2.1, 2.2, 2.3, 3.1 — users can see and dismiss notifications in-app.
- Phase 2 (weeks 5–6): Items 3.2, 4.1, 4.2 — optimistic UI and email suppression preference.
- Deferred: Real-time WebSocket delivery, admin bulk management, notification tagging.

---

## Quality Checklist

- Every Level 1 component has a clear, non-overlapping boundary — no work item belongs to two categories
- Every Level 3 item has a concrete definition of done (you can answer "is this done?" with yes or no)
- All sizing estimates are explicit; no items are left unestimated
- The dependency map identifies at least one critical path and flags any items that block multiple downstream tasks
- The scope boundary document explicitly addresses at least two ambiguous items and records a decision for each
- The phasing plan delivers something independently valuable at the end of Phase 1, not just infrastructure

---

## Limitations

- Decomposition without domain knowledge produces clean but unrealistic WBSs — validate with the people doing the work
- Level 3 estimates are rough orders of magnitude, not commitments

---

## Compatible Modules

- `/problem_decomposition/problem_statement` — Use before scope decomposition to ensure the initiative is well-defined before breaking it down
- `/problem_decomposition/root_cause_analysis` — Use when scope creep or a failing project triggers the decomposition; RCA identifies why scope drifted before decomposing the corrective work
- `/planning/milestone_planning` — Use after scope decomposition to convert the phased WBS into a calendar-aligned milestone plan with owners
- `/decision_making/prioritization` — Use alongside Step 5 phasing when there are competing stakeholder priorities about which items belong in MVP
