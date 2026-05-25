# Example: Choosing an Event-Streaming Architecture (ADR)

A staff engineer at a mid-size SaaS company is leading the architecture decision for a new event-streaming system. The current homegrown queue — a PostgreSQL table polled by background workers — is creaking under load, and the engineering team has decided to replace it. Most stakeholders, including the VP of Engineering, are pushing for Apache Kafka because it's the industry default answer for "event streaming." The staff engineer has doubts. The workload is modest throughput (peak ~5K events/min), ordering guarantees are critical, and the ops team is three people. She has one week to write an ADR that either validates Kafka or makes the case for an alternative.

The challenge isn't purely technical. Kafka is the safe answer socially — if it goes wrong, no one gets blamed for recommending the industry standard. Any alternative recommendation will require a substantially more rigorous argument because she's arguing against gravity. The modules below are used to build that argument from first principles so the ADR can withstand stakeholder challenge.

---

## Modules Used

- **`frameworks/first_principles.md`** — strips away the "Kafka is the standard" assumption to examine what the system actually needs to do at a fundamental level
- **`problem_decomposition/constraint_mapping.md`** — maps hard vs. soft vs. assumed constraints to find which ones actually govern the decision
- **`analysis_modes/red_team_mode.md`** — attacks the Kafka recommendation as a motivated adversary to surface what proponents aren't saying
- **`frameworks/second_order_effects.md`** — traces the downstream organizational and operational consequences of the Kafka choice beyond the immediate technical fit
- **`frameworks/inversion.md`** — asks what would guarantee this architecture decision fails, then uses that to define what the right choice must avoid
- **`decision_models/prioritization_engine.md`** — produces a scored, defensible ranking of the three candidate architectures against the actual requirements

---

## Walkthrough

### Stage 1: First Principles — What Does This System Actually Need to Do?

**Why now:** The Kafka default is a reasoning-by-analogy move: "Netflix uses Kafka, Confluent made it mainstream, large companies use it for streaming — therefore we should use it." First principles reasoning requires stripping that analogy away and asking what this specific system needs to accomplish. The answer may justify Kafka — or it may not. But the analysis should start there, not with the conclusion.

**Prompt used:**

```text
You are a first-principles reasoning engine.

Problem or belief to examine: We need Apache Kafka to replace our homegrown PostgreSQL-based event queue because Kafka is the industry standard for event streaming and will scale to our future needs.

Step 1 — Identify all assumptions baked into this problem or belief. List them explicitly.

Step 2 — For each assumption, ask: is this actually verifiable, or is it inherited convention? Mark each as [VERIFIED], [UNVERIFIED], or [CONVENTION].

Step 3 — Discard all UNVERIFIED and CONVENTION assumptions. What remains?

Step 4 — From only the verified foundational truths, reason forward. What does this change about how we should approach the problem?

Step 5 — Produce a revised framing of the original problem or belief based purely on first principles.

Context: Peak throughput ~5K events/min; strong ordering guarantees required within entity streams; ops team of 3; current pain is reliability and operational overhead of the homegrown queue, not throughput.
```

**AI Output (illustrative):**

> **Assumptions identified:**
> - "Kafka is the industry standard for event streaming" [CONVENTION] — true that Kafka is widely adopted, but "industry standard" doesn't imply "right for this use case"
> - "Kafka will scale to our future needs" [UNVERIFIED] — scale requirements are unspecified; "future needs" is doing significant work here
> - "We need event streaming" [UNVERIFIED] — the actual requirement is reliable, ordered, at-least-once delivery of events between services; whether this requires a streaming architecture vs. a reliable queue is a question, not a given
> - "Our current pain is throughput-related" [LIKELY WRONG] — the stated pain is reliability and operational overhead
>
> **What remains after discarding convention and unverified assumptions:**
> - We process approximately 5K events/min at peak
> - We need ordering guarantees within entity streams (not globally)
> - We have a small ops team
> - Our current system's failure modes are reliability and operational complexity, not throughput
>
> **Revised framing from first principles:** We need a reliable, operationally simple event-delivery system that guarantees ordering within entity partitions and handles ~5K events/min with headroom. The original requirement for "Kafka" is a solution framing, not a problem framing. The actual requirement is a reliable, ordered, low-ops-burden event delivery system — and whether Kafka is the right implementation of that is an open question.

**Takeaway:** The first-principles analysis didn't conclude that Kafka is wrong — it concluded that the question was being asked wrong. The real question is: which architecture best solves reliability + ordering + ops simplicity at this scale? That's a different question than "should we use Kafka?"

---

### Stage 2: Constraint Mapping — Separating Hard Requirements from Organizational Preferences

**Why now:** With the real question established, the constraint landscape needs to be mapped. Some constraints are hard (ordering guarantees), some are soft (team familiarity with Kafka tooling), and some are assumed ("we'll outgrow anything lighter than Kafka"). Getting these wrong means optimizing against the wrong constraints.

**Prompt used:**

```text
You are a constraint mapping engine.

Problem or goal: Select an event-streaming architecture that replaces our current homegrown PostgreSQL queue.

Context: Mid-size SaaS company; peak ~5K events/min; strong ordering requirements within entity streams (not global); ops team of 3; current pain is reliability and ops overhead; candidate options are Apache Kafka, Postgres-as-queue (pg-boss or similar), NATS JetStream, and AWS SQS+SNS.

Step 1 — Constraint Inventory
List every constraint you can identify across: time, resource, technical, legal/regulatory, organizational, and external.

Step 2 — Classification: [HARD] / [SOFT] / [ASSUMED]

Step 3 — Binding Constraint
Which single constraint, if removed, would have the largest positive impact on achieving the goal?

Step 4 — Leverage Analysis
For SOFT and ASSUMED constraints: what would it take to relax them, and what does relaxing them unlock?

Step 5 — Recommendation on what to challenge.
```

**AI Output (illustrative):**

> **Constraint Analysis:**
>
> | Constraint | Type | Notes |
> |---|---|---|
> | Ordering within entity streams required | HARD | Non-negotiable; ordering failures cause correctness bugs |
> | At-least-once delivery required | HARD | Data loss unacceptable |
> | Ops team capacity: 3 people, mixed skill set | HARD | Cannot maintain a system requiring dedicated Kafka expertise |
> | Peak throughput: 5K events/min (3M/day) | SOFT | Real, but leaves headroom for multiple architectures |
> | "Must scale to 10x" | ASSUMED | Not a current requirement; no evidence this will be needed in <3 years |
> | Team is "familiar" with Kafka tooling | ASSUMED | Familiarity with managed Kafka (Confluent Cloud) ≠ operational expertise with self-managed Kafka |
> | Must use open-source | ASSUMED | Never formally decided; managed services may be preferable |
> | Kafka is organizationally expected | SOFT | VP preference, but soft: can be changed with a compelling argument |
>
> **Binding Constraint:** Ops team capacity. A three-person ops team with mixed skills cannot safely operate self-managed Kafka — Kafka's operational footprint (ZooKeeper/KRaft, replication management, consumer group monitoring, partition rebalancing) requires dedicated expertise. If this constraint is relaxed (managed Kafka, e.g., Confluent Cloud or MSK), Kafka becomes viable operationally, at significant cost. If it's held firm for self-managed deployment, Kafka is disqualified on ops grounds alone.
>
> **Key ASSUMED constraint to challenge:** "Must scale to 10x." This is driving significant architectural weight toward Kafka. If current throughput is ~5K events/min and there's no concrete product roadmap requiring 50K events/min, the scale argument for Kafka is not a current constraint — it's a hedge against uncertainty that comes at real cost.

**Takeaway:** The binding constraint is ops capacity, not throughput. And the most important assumption to challenge is the "we'll need Kafka-scale eventually" claim — which, on examination, is an unfalsified assumption doing a lot of work in the pro-Kafka argument.

---

### Stage 3: Red Team Mode — Attacking the Kafka Recommendation

**Why now:** The first-principles and constraint analysis are questioning Kafka, but the ADR will be reviewed by people who came in convinced of Kafka. Before making the alternative argument, the staff engineer needs to understand the strongest version of the Kafka case — and find its weaknesses — so the ADR can respond to it rather than ignore it.

**Prompt used:**

```text
You are operating in Red Team Mode.

Your role: motivated, intelligent adversary. Your job is to find every flaw, weakness, bad assumption, and vulnerability in the following plan. You are not trying to be helpful — you are trying to break it.

Subject to red team: The recommendation to NOT use Kafka and instead evaluate Postgres-as-queue, NATS JetStream, or AWS SQS+SNS for an event-streaming replacement project.

Context: Mid-size SaaS, 5K events/min peak, ordering requirements, 3-person ops team, one-week ADR timeline.

Attack vectors:
1. Core Assumption Attacks — what are the 3 most important assumptions this depends on, and why is each probably wrong?
2. Logical Weaknesses
3. Competitive / External Threats — who benefits from this failing?
4. Execution Failures — what specific execution problems will kill this?
5. The Thing No One Wants to Say
6. Steelman, Then Destroy

Final verdict: How strong is the non-Kafka argument against adversarial scrutiny? Single most likely cause of failure.
```

**AI Output (illustrative):**

> **Core Assumption Attacks:**
>
> 1. "Ops team can't handle Kafka" — Attacked: This assumes self-managed Kafka. Confluent Cloud or AWS MSK eliminates the operational burden almost entirely. The non-Kafka argument conflates "Kafka" with "self-managed Kafka." If managed Kafka is on the table, the ops argument against Kafka collapses.
>
> 2. "5K events/min doesn't need Kafka-scale" — Attacked: Throughput is not the only reason to choose Kafka. Kafka's consumer group model, replay capability, and ecosystem (Kafka Connect, ksqlDB) provide architectural flexibility that simpler queues don't. The non-Kafka argument underweights these capabilities by focusing only on throughput.
>
> 3. "NATS or Postgres-as-queue has lower ops burden" — Attacked: NATS JetStream is not widely understood by ops teams. Postgres-as-queue has its own scaling failure modes (table bloat, polling overhead). Neither is as simple as the argument suggests at production scale.
>
> **The Thing No One Wants to Say:** The VP wants Kafka. If the ADR recommends against it and then the chosen alternative has a production incident in year one, the author of that ADR will own the failure politically in a way that a Kafka failure would not. This isn't a technical argument, but it's real, and ignoring it means the ADR will be written in a way that doesn't address it.
>
> **Steelman, Then Destroy:** The strongest Kafka argument: "At 5K events/min, we're below Kafka's floor — but Kafka's real value is architectural optionality. Once we commit to Kafka, we can add consumers, replay events for debugging, connect to data pipelines, and scale to 100x without re-architecting. Choosing a simpler queue is optimizing for the next 18 months at the cost of the next 5 years." Destroyed: This argument proves too much. By this logic, organizations should always choose the most capable system available regardless of current needs. It treats optionality as free, when in reality it carries real operational and complexity costs that are paid now for benefits that may never materialize.
>
> **Severity: 5/10.** The non-Kafka argument is defensible but has a genuine gap: it hasn't addressed managed Kafka (Confluent Cloud / MSK). Until it does, the ops argument is a hole that Kafka proponents will exploit immediately.

**Takeaway:** The red team found the critical gap — the ADR needs to explicitly address managed Kafka and explain why it's still not the right choice (or conclude that it is). It also surfaced the political dimension that the technical analysis was ignoring, which the ADR should acknowledge rather than pretend doesn't exist.

---

### Stage 4: Second-Order Effects — Tracing the Downstream Consequences

**Why now:** Most architecture decisions are evaluated on technical fit. Second-order effects analysis forces the evaluation to include what happens to the team, the organization, and the system's evolution after the decision is made.

**Prompt used:**

```text
You are a second-order effects analyst.

Decision or action to analyze: Choosing Apache Kafka (Confluent Cloud managed) as the event-streaming infrastructure.

Context: Mid-size SaaS company; 3-person ops team; team currently has moderate Kafka familiarity from managed services; peak ~5K events/min; strong ordering requirements; the alternative options considered were Postgres-as-queue, NATS JetStream, and AWS SQS+SNS.

Step 1 — First-order effects: immediate, obvious consequences. List 3–5.
Step 2 — For each first-order effect: "And then what?" Derive second-order effects.
Step 3 — For the most significant second-order effects: derive third-order effects.
Step 4 — Most dangerous second/third-order effect.
Step 5 — Most valuable unexpected upside.
Step 6 — Revised recommendation accounting for full effects map.

Be specific. Generic effects are insufficient.
```

**AI Output (illustrative):**

> **First-order → Second-order chains:**
>
> "Team adopts Confluent Cloud" → [2nd order] Kafka becomes the de-facto standard for internal event infrastructure → [3rd order] New services default to Kafka even where a simpler queue would do; organizational knowledge concentrates in Kafka patterns; alternative architectures atrophy.
>
> "Managed Kafka eliminates ops burden" → [2nd order] Team lacks deep Kafka expertise when cloud cost scales or when unusual failure modes appear → [3rd order] When Confluent Cloud pricing becomes prohibitive at 10x scale, or when a partition imbalance causes degraded performance, the team has no institutional knowledge to respond. They've outsourced the expertise along with the operations.
>
> "Kafka's replay capability is available" → [2nd order] Engineering teams start building debugging and audit workflows that depend on Kafka replay → [3rd order] These workflows create a lock-in that makes migrating away from Kafka later far more expensive than the original adoption decision suggested.
>
> **Most dangerous second-order effect:** Expertise externalization. A managed Kafka deployment that the team doesn't deeply understand creates a silent organizational fragility. The ops burden is transferred to Confluent Cloud, but the knowledge that would allow the team to respond to non-standard failure modes, cost spikes, or architectural limitations goes with it.
>
> **Most valuable unexpected upside:** Kafka's ecosystem (Kafka Connect, schema registry, stream processing) creates genuine data architecture optionality that would allow adding a data pipeline to the analytics stack in the future without new infrastructure.
>
> **Revised recommendation:** Managed Kafka is viable on first-order analysis. The second-order risk is expertise externalization, which matters more as the system becomes more central to product operations. The ADR should include a requirement: if Kafka is chosen, at least one engineer must achieve genuine operational depth (not just consumer API familiarity) within 6 months, as a condition of the decision.

**Takeaway:** Second-order analysis didn't reverse the Kafka evaluation — it added a condition. Managed Kafka is viable, but only if it comes with a team knowledge investment requirement. Without that, the managed service creates a fragility that the technical evaluation misses entirely.

---

### Stage 5: Inversion — What Would Make This Architecture Decision Fail?

**Why now:** The analysis has identified the viable options and their tradeoffs. Before scoring them, inversion forces an explicit map of what failure looks like for each — which prevents the decision from being optimized against best-case scenarios.

**Prompt used:**

```text
You are an inversion reasoning engine.

Desired outcome: Select and implement an event-streaming architecture that runs reliably in production, doesn't create excessive ops burden, satisfies ordering requirements, and doesn't require replacement within 3 years.

Step 1 — Invert: what actions, decisions, or conditions would guarantee this outcome fails? Aim for at least 10 failure modes.

Step 2 — For each failure mode: Likelihood [LOW/MEDIUM/HIGH] and Severity [LOW/MEDIUM/HIGH/FATAL].

Step 3 — Top 3 failure modes (highest combined likelihood + severity).

Step 4 — For each top failure mode: describe what a plan that specifically avoids this would look like.

Step 5 — Summary: "To succeed at choosing a durable event-streaming architecture, the most important things to avoid are..."
```

**AI Output (illustrative):**

> **Top 3 failure modes:**
>
> 1. **Choose based on social proof rather than actual requirements** [HIGH likelihood / HIGH severity] — The decision gets made because Kafka is the safe, expected answer rather than because it best matches the actual constraint set. Result: over-engineered infrastructure that the team can't operate confidently and that creates organizational debt. This is the highest-likelihood failure mode for this specific decision.
>
> 2. **Underestimate operational complexity of chosen solution** [MEDIUM / HIGH] — Architecture that looks simple in design requires unexpected operational work in production (NATS JetStream cluster management; Kafka partition rebalancing; Postgres table bloat). The ops team discovers this 6 months post-launch. Avoid by: building and operating a production-like environment before committing, and verifying with teams at similar scale who have operated the chosen system.
>
> 3. **Optimize for current throughput, underprovision for ordering complexity** [MEDIUM / FATAL] — Ordering within entity streams is described as a hard requirement but is underweighted in the selection criteria because throughput gets more airtime. An architecture that satisfies throughput but has edge cases in ordering guarantees causes correctness bugs that are expensive to diagnose. Avoid by: making ordering guarantee verification the primary acceptance criterion, not a secondary one.
>
> **Summary:** To succeed, the most important things to avoid are: making a social-proof decision without validating it against actual constraints; choosing a system whose operational failure modes aren't understood before adoption; and treating throughput as the primary criterion when ordering correctness is the actual hard requirement.

**Takeaway:** The inversion analysis clarified that the highest-likelihood failure mode is a process failure (deciding based on social proof), not a technical failure. This directly informs how the ADR should be framed — it needs to demonstrate that the recommendation is requirements-driven, not consensus-driven.

---

### Stage 6: Prioritization Engine — Scoring the Candidates

**Why now:** All the analysis is in. The ADR needs a defensible ranked recommendation. The prioritization engine forces explicit, comparable scoring across the criteria that matter — not just a prose argument.

**Prompt used:**

```text
You are a prioritization engine. Produce a defensible, scored ranking of the options below.

Options to prioritize:
1. Kafka (self-managed, on Kubernetes) — full control, highest ops burden
2. Kafka (managed, Confluent Cloud or AWS MSK) — reduced ops burden, vendor dependency, higher cost
3. NATS JetStream (self-managed) — lightweight, fast, less ecosystem maturity
4. Postgres-as-queue (pg-boss on existing Postgres cluster) — lowest new infrastructure, limits future throughput
5. AWS SQS+SNS — fully managed, limited ordering guarantees (FIFO SQS handles per-queue ordering), AWS lock-in

Scoring criteria (1–10):

- Ops burden fit (3-person team): 1 = extremely high ops burden, 10 = minimal ops burden
- Ordering guarantee quality: 1 = best-effort ordering only, 10 = strong per-entity ordering guaranteed
- Cost at current scale (~5K events/min): 1 = high cost, 10 = minimal cost
- Strategic fit (3-year horizon, avoiding premature over-engineering): 1 = poor fit, 10 = excellent fit

Weights: Ops burden 35%, Ordering guarantees 30%, Cost 20%, Strategic fit 15%.

Instructions:
1. Score each option across all four criteria
2. Calculate weighted score
3. Rank options highest to lowest
4. Top 2: one-sentence justification each
5. Bottom item: one sentence explaining lowest ranking
6. Flag any option scoring <5 on ordering guarantees regardless of overall score — these are disqualifiers
```

**AI Output (illustrative):**

> | Option | Ops Burden | Ordering | Cost | Strategic Fit | Weighted Score |
> |---|---|---|---|---|---|
> | NATS JetStream | 7 | 8 | 9 | 7 | 7.65 |
> | Postgres-as-queue | 9 | 8 | 9 | 5 | 7.90 |
> | Kafka managed | 7 | 9 | 5 | 8 | 7.45 |
> | AWS SQS FIFO | 8 | 6 | 7 | 6 | 6.95 |
> | Kafka self-managed | 2 | 9 | 8 | 6 | 5.55 |
>
> **Ranking:** Postgres-as-queue (7.90) > NATS JetStream (7.65) > Kafka managed (7.45) > AWS SQS FIFO (6.95) > Kafka self-managed (5.55)
>
> **Top 2 Justifications:**
> - Postgres-as-queue: At this throughput, extending the existing Postgres cluster with a proven queue library (pg-boss) eliminates new infrastructure entirely while delivering strong ordering guarantees and negligible ops overhead — the strongest fit against the actual constraint set.
> - NATS JetStream: A purpose-built, lightweight streaming system with genuine ordering support and a very low ops footprint; strong second option if future throughput growth beyond Postgres-queue's range is anticipated.
>
> **Bottom item:** Kafka self-managed scores lowest because the ops burden score of 2 reflects a system whose operational requirements genuinely exceed a 3-person team's safe capacity, regardless of its technical strengths.
>
> **Ordering flag:** AWS SQS FIFO scored 6 on ordering — acceptable within a queue but with FIFO message groups being a limited implementation of the per-entity ordering required. Flag for verification before use.

**Takeaway:** The scored analysis produces an unexpected result: Postgres-as-queue ranks first. Not because it's the most sophisticated system, but because it best matches the actual constraint set that the earlier modules surfaced. This is the non-default recommendation the staff engineer needs to be able to defend.

---

## Synthesis

**ADR Recommendation: Postgres-as-queue (pg-boss) as primary, NATS JetStream as contingency**

The recommendation that emerges from this analysis is not what the room expected, and it's worth being explicit about why it's the right recommendation and what it's not claiming.

The ADR recommends extending the existing PostgreSQL infrastructure using pg-boss (or a similar mature pg-queue library) as the replacement event queue, rather than adopting Kafka or a new streaming system.

**The reasoning in four points:**

One: The problem being solved is not throughput — it's reliability and ops overhead. The current system's failure mode is operational fragility, not scale. Kafka solves a different problem (throughput at scale) and introduces significant new operational requirements. Adopting it for this use case is solving the wrong problem with the right tool for a different problem.

Two: The binding constraint is ops team capacity. A three-person ops team cannot safely operate self-managed Kafka. Managed Kafka (Confluent Cloud, MSK) removes the day-to-day burden but externalizes expertise in a way that creates organizational fragility when the system behaves unexpectedly. Postgres-as-queue runs on infrastructure the team already understands and operates.

Three: Per-entity ordering guarantees are satisfied by Postgres-queue implementations at this throughput. The ordering requirement is the hardest technical constraint; Postgres-queue handles it with strong transactional guarantees that are at least as reliable as Kafka's per-partition ordering in this use case.

Four: The "we'll need Kafka-scale eventually" argument is an unverified assumption that is doing the work of a hard requirement. If throughput requirements change materially (sustained >50K events/min), this ADR should be revisited. The recommendation explicitly includes a throughput threshold trigger: if peak throughput exceeds 15K events/min for 30 consecutive days, initiate an ADR review.

**The unusual angle the modules surfaced:** The strongest argument this process produced is not that Kafka is technically wrong — it's that adopting Kafka in this context is a process error dressed up as a technical decision. The social proof framing ("industry standard") and the over-indexed scale argument ("future needs") are doing most of the work in the Kafka recommendation. Strip those away, and Kafka's actual advantages (throughput at massive scale, ecosystem breadth, replay capability) are real but not required by this team's actual constraint set right now.

The ADR explicitly acknowledges the political dimension: recommending against the VP's preference carries career risk for the author if the chosen alternative fails. The mitigation is a rigorous requirements-to-recommendation traceability in the ADR itself, and a clear trigger condition for revisiting if the decision proves wrong.

---

## Key Takeaways

- **First principles before options comparison.** Running a prioritization engine without first-principles grounding means scoring options against the wrong criteria. The sequence matters: establish what the system actually needs to do before evaluating what systems exist.
- **Constraint mapping reveals which constraints are doing real work.** The ops team capacity constraint was the binding constraint all along, but it was being obscured by the throughput and scale conversation. Constraint mapping surfaces the binding constraint explicitly.
- **Red teaming your own recommendation is more useful than red teaming the alternatives.** The red team found the genuine gap in the non-Kafka argument (managed Kafka wasn't addressed) before stakeholders did. That's the point.
- **Second-order effects are where architecture decisions go wrong.** The expertise externalization risk from managed Kafka is not visible in first-order analysis. It only shows up when you trace what happens after adoption — and it's the kind of thing that produces a painful surprise 18 months later.
- **Inversion clarifies what success requires you to avoid.** The highest-likelihood failure mode was a process failure (social proof decision), not a technical one. The ADR needed to demonstrate requirements-driven reasoning precisely because process failure was the primary risk.
- **Scored prioritization makes the non-default recommendation defensible.** The Postgres-as-queue recommendation is easier to defend because it comes out of an explicit, traceable scoring process against criteria the organization agreed on — not from the author's personal preference.

---

## Adapt This Example

**If you're writing any ADR where the expected answer isn't your answer:**
The sequence here — first principles, constraint mapping, red team, second-order effects, inversion, prioritization — produces a requirements-to-recommendation trace that is hard to dismiss as "just an opinion." ADRs are often lost in argument; a process trace like this changes the terrain.

**If you're evaluating build-vs-buy or system selection decisions:**
Constraint mapping is particularly valuable here. Most build-vs-buy arguments fail because they're comparing capabilities, not constraints. The binding constraint (ops team capacity, in this case) often governs the decision more than any capability comparison.

**If your decision has political dimensions:**
Name them. The red team surfaced the political risk explicitly, and the synthesis addressed it. ADRs that pretend politics don't exist are less credible than ones that acknowledge them and explain why the technical recommendation should hold anyway.

**If you're working with a team that defaults to industry-standard solutions:**
Run `frameworks/first_principles.md` first. "Industry standard" and "best for our context" are not synonyms. First principles doesn't reject industry standards — it requires them to be justified by actual requirements rather than social proof.

**If you want to apply the throughput-trigger pattern:**
The explicit threshold ("if peak throughput exceeds X for Y days, revisit this ADR") is a decision durability technique that protects the author and the organization. Any architecture decision made under current constraints should include explicit conditions under which it should be reconsidered. Use `frameworks/second_order_effects.md` to identify what changes in the environment would make the current decision wrong.
