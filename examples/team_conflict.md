# Example: Team Conflict — Resolving the Microservices Debate

Dev is the engineering manager of an 11-person team at a Series B SaaS company. For several months, the team has been splitting — hardening, in fact — over whether to migrate the platform from a modular monolith to microservices. Camp A (five engineers, including the two most senior) argues that the monolith is creating velocity bottlenecks and slowing onboarding. Camp B (four engineers, including the original author of the monolith) argues that microservices solve the wrong problem at their scale, introduce serious operational complexity, and "fix the symptom not the cause." Two engineers are neutral. The CTO has asked Dev for a recommendation in 10 days.

What makes this scenario genuinely difficult is not the technical question — reasonable engineers disagree on that — but the fact that the technical question and the people question are tangled together in ways that can't be cleanly separated. Two senior engineers in Camp A have hinted they may leave if the decision goes against microservices. The engineer who built the monolith has a significant identity stake in the outcome. And yet both camps contain real technical arguments that deserve serious consideration, not just as cover for interpersonal dynamics.

This is the kind of problem where a purely analytical recommendation — even a correct one — will fail if it doesn't account for the team psychology it will land in. The modules below work at both layers.

---

## Modules Used

- **`frameworks/steelmanning.md`** — Dev must articulate the strongest possible version of each camp's position before forming a view, or the recommendation will be dismissible as having never really engaged with the other side
- **`frameworks/first_principles.md`** — strip away the microservices vs. monolith framing entirely and ask what the actual constraints and goals are at this team's real scale
- **`frameworks/dialectical_thinking.md`** — use the thesis/antithesis tension between the two camps as raw material for a synthesis that neither camp initially proposed
- **`mental_models/chesterton_fence.md`** — the monolith exists for reasons that were good at the time; understand those reasons completely before deciding whether dismantling it is wise
- **`mental_models/hanlon_razor.md`** — the engineers in both camps are not acting in bad faith; attributing bad faith will poison the resolution process before it starts
- **`analysis_modes/operator_mode.md`** — whatever recommendation emerges, it must land as a specific, executable plan with owners and timelines, not a philosophical position

---

## Walkthrough

### Stage 1: Steelmanning — Building the Strongest Case for Each Side

**Why first:** Dev has been listening to both camps argue for weeks. That means she has heard the weakest versions of each argument (the ones people deploy when frustrated and trying to win a room) and the moderate versions (the ones people deploy when trying to seem reasonable). She has not necessarily heard the strongest versions — the ones that, if articulated honestly, would actually give the other side pause. Until the strongest versions of both arguments are on paper, any recommendation is implicitly responding to the weakest ones.

Steelmanning also does something important for the team: when Dev presents her recommendation, both camps need to believe they were understood. If Camp B reads Dev's write-up and sees a caricature of their position dismissed in two sentences, the recommendation will be rejected on grounds of process even if it's correct on substance.

**Prompt used:**

```text
You are a steelmanning engine. Your job is to construct the strongest possible version of each argument below — not to evaluate them yet, and not to balance them against each other. Each case should be strong enough that a reasonable expert in the relevant field would recognize it as the best version of that position.

Context: An 11-person engineering team at a Series B SaaS company is debating whether to migrate from a modular monolith (built 3 years ago) to microservices. The company is projected to grow from 11 engineers to 40 by end of year. The CTO has requested a recommendation in 10 days.

Argument A to steelman: The team should migrate to microservices. The monolith is creating velocity bottlenecks and slowing onboarding. Microservices are the right architecture for where the team is going.

Argument B to steelman: The team should stay with the modular monolith and double down on modularization. Microservices introduce significant operational complexity and fix the symptom, not the cause, of their velocity problems.

For each argument:
1. State the core technical claim in its strongest form — the version that a senior engineer who has seen both architectures succeed and fail would find credible.
2. State the strongest empirical support: what real-world patterns does this argument correctly identify?
3. State the strongest predictive claim: what does this argument predict will happen if the other side wins, and why is that prediction credible?
4. State what this argument gets right that the other side tends to underweight or dismiss.

Do not create a strawman of either side. Do not let either argument be easily dismissed.
```

**AI Output (illustrative):**

> **Steelman of Camp A — Migrate to Microservices:**
>
> *Core technical claim:* A modular monolith, however well-structured, has a fundamental deployment coupling problem that becomes load-bearing at a certain team size. When 11 engineers grow to 40, the shared deployment pipeline, shared runtime, and shared dependency graph create coordination overhead that no amount of internal modularization eliminates. The problem isn't code organization — it's release coordination, which worsens superlinearly with team size.
>
> *Strongest empirical support:* Organizations that successfully scaled past 40-80 engineers on a monolith did so at significant velocity cost: long PR review queues because everyone is in the same codebase, all-or-nothing deployment windows that slow iteration, and onboarding friction because new engineers must understand the full system before contributing safely to any part of it. These are documented, recurring patterns, not isolated cases.
>
> *Strongest predictive claim:* If the team stays on the monolith and grows to 40 engineers, they will face these coordination problems at scale — at which point a migration will be both more urgent and more expensive, because a larger codebase with more active contributors is harder to extract. The Camp A argument is essentially: the migration cost is lower now than it will be, and the value is higher now because it removes a scaling ceiling before it becomes a crisis.
>
> *What Camp A gets right that Camp B underweights:* The velocity problem is not primarily about code quality. A well-modularized monolith can still have terrible deployment coordination. Camp B conflates "the code is organized well" with "the team can deploy independently," which are different things.
>
> ---
>
> **Steelman of Camp B — Modularize and Stay:**
>
> *Core technical claim:* At 11 engineers, and likely even at 40, the velocity problems being attributed to the monolith's architecture are actually attributable to process and modularization debt. Microservices at this scale introduce operational complexity — distributed tracing, service mesh management, independent deployment pipelines, network partition handling, contract testing — that exceeds the cost of the velocity problems being solved. The real constraint is not architecture; it's engineering discipline within the existing architecture.
>
> *Strongest empirical support:* The graveyard of premature microservices migrations is well-documented. Companies at 30-50 engineers who moved to microservices before establishing strong operational foundations spent years dealing with distributed system problems that their monolith never had: cascading failures, observability gaps, local development complexity, and the inability to do a simple end-to-end test. Several returned to a monolith or to a "modular monolith done right" architecture after paying the microservices tax.
>
> *Strongest predictive claim:* If the team migrates now, the operational burden of running microservices will consume the engineering capacity that the migration was supposed to free. The velocity gain from independent deployments will be partially or entirely offset by the overhead of operating a distributed system with a team that does not yet have the infrastructure, tooling, or operational expertise to do it well. The diagnosis is velocity bottlenecks; the cure introduces a different class of bottleneck.
>
> *What Camp B gets right that Camp A underweights:* Microservices solve a specific problem — independent deployment and scaling of bounded contexts — at a specific cost that many teams don't fully account for before migration. The question isn't whether microservices are good architecture in principle; it's whether the team has the operational maturity to capture the benefits without drowning in the costs.

**Takeaway:** With both arguments in their strongest form, Dev can now see something important: the two camps are not actually disagreeing about the same thing. Camp A is arguing about what happens at 40 engineers; Camp B is arguing about what the team can operationally afford right now. These are different questions, and the synthesis will need to address both.

---

### Stage 2: First Principles — What Are the Actual Constraints and Goals?

**Why now:** The steelmanning revealed that both camps are making structurally different arguments, but both are still within the microservices vs. monolith frame. First principles reasoning forces the question out of that frame entirely: what does this team actually need its architecture to do, given its real constraints, at its real current and projected scale?

The danger of skipping this step is that Dev recommends a winner in the microservices vs. monolith debate without ever asking whether that's the right debate. Architecture debates have a way of absorbing all the oxygen in a room even when the underlying problem has a different shape.

**Prompt used:**

```text
You are a first-principles reasoning engine.

Problem or belief to examine: Our team needs to migrate from a modular monolith to microservices to solve our velocity bottlenecks and prepare for scaling from 11 to 40 engineers.

Step 1 — Identify all assumptions baked into this problem or belief. List them explicitly.

Step 2 — For each assumption, ask: is this actually verifiable, or is it inherited convention? Mark each as [VERIFIED], [UNVERIFIED], or [CONVENTION].

Step 3 — Discard all UNVERIFIED and CONVENTION assumptions. What remains?

Step 4 — From only the verified foundational truths, reason forward. What does this change about how we should approach the problem?

Step 5 — Produce a revised framing of the original problem or belief based purely on first principles.

Context: Series B SaaS company, 11-person engineering team growing to a projected 40 by end of year. Modular monolith built 3 years ago. Stated problems: velocity bottlenecks and slow onboarding. The team has no current microservices operational experience. Two senior engineers say they may leave if the decision goes against migration.
```

**AI Output (illustrative):**

> **Assumptions identified:**
>
> - "We have velocity bottlenecks" [VERIFIED — stated as experienced by multiple engineers; the symptom is real]
> - "The monolith is causing the velocity bottlenecks" [UNVERIFIED — correlation between monolith and velocity problems is asserted, not demonstrated; the cause has not been isolated]
> - "Microservices will solve the velocity bottlenecks" [UNVERIFIED — depends on whether architecture is actually the cause; microservices solve deployment coupling, not all velocity problems]
> - "We need to prepare for 40 engineers" [VERIFIED — headcount projection is a business reality]
> - "Microservices are the right architecture for 40 engineers" [CONVENTION — this is industry pattern-matching, not a first-principles claim; companies at 40 engineers run both architectures successfully]
> - "Migration now is better than migration later" [UNVERIFIED — depends on actual current cost of the monolith vs. migration cost; not yet analyzed]
> - "Modularization alone cannot solve the problem" [UNVERIFIED — this is the crux of the disagreement; has not been rigorously tested]
>
> **What remains after discarding convention and unverified assumptions:**
> - The team experiences real velocity problems
> - The team will grow significantly this year
> - The team has no operational microservices experience
> - The monolith is three years old and was built for a different team size
>
> **Revised framing from first principles:** The actual problem is: this team has velocity problems whose cause has not been rigorously diagnosed. The team will grow by approximately 3.6× this year, which will stress any architecture. The architectural question cannot be responsibly answered until the cause of the velocity problems is isolated — because if the cause is architectural coupling, microservices are relevant; if the cause is modularization debt, testing discipline, or process friction, microservices will not solve it and may worsen it.

**Takeaway:** First principles produced a disruptive insight: the cause of the velocity problems hasn't been isolated. Both camps have been arguing about the cure without a diagnosis. Dev's first action before making any architectural recommendation should be a short, structured retrospective on where velocity is actually lost — with data.

---

### Stage 3: Chesterton's Fence — Understanding Why the Monolith Exists Before Dismantling It

**Why now:** The monolith was built three years ago by a senior engineer who is now in Camp B. Before deciding whether to migrate away from it, Dev needs to understand exactly why it was built the way it was built — not as a courtesy to its author, but because those reasons are information. If the constraints that justified the original design still exist, the case for migration is weaker. If they don't, that changes the calculus.

Chesterton's Fence is the principle that you should not remove a fence — or an architecture — until you understand why it was put there. The original author's Camp B position may partly be identity-protective, but it also may contain institutional knowledge that Camp A is discounting.

**Prompt used:**

```text
You are a Chesterton's Fence analyst. Your job is to reconstruct the reasoning behind an existing decision before evaluating whether it should be changed.

The fence: A modular monolith architecture built three years ago for a SaaS product. At the time of construction, the team was smaller (likely 3-5 engineers), the product was earlier stage, and the company was pre-Series B. The engineer who built it is now one of the most senior people on the team.

Questions to answer:
1. What constraints likely existed three years ago that would have made a modular monolith the correct architectural choice at the time? Be specific about the engineering, organizational, and business context.
2. What did the original design likely get right that a microservices architecture at that time would have gotten wrong?
3. Which of those original constraints probably still hold today? Which have likely changed?
4. What does the fact that the system has operated for three years without a full rewrite tell us about the quality of the original design decisions?
5. What is the risk of dismantling this architecture without fully understanding what it was doing correctly?

Context: The original author is now defending the architecture against a migration proposal. The company has grown significantly and is projected to grow further. The architecture is described as "modular" — meaning it has internal module boundaries — but is deployed as a single unit.
```

**AI Output (illustrative):**

> **Original constraints that justified a monolith:**
>
> At 3-5 engineers, a monolith is almost always the correct choice. The operational overhead of microservices — service discovery, independent deployments, distributed tracing, network fault handling — requires engineering capacity that a small team simply doesn't have. A modular monolith at that stage gives you clean internal boundaries (which reduce coupling and enable future extraction) while keeping operational complexity low. This is not a compromise; it is the correct engineering trade-off for that context.
>
> The decision to build modularly — rather than a big ball of mud — suggests the original author was thinking ahead. A modular monolith is substantially easier to extract from later than a poorly-structured one. The internal module boundaries the system has are an asset that a wholesale migration would need to respect and leverage, not discard.
>
> **What the original design probably got right:**
> Rapid iteration. Three years of feature shipping without a major rewrite suggests the architecture did not become an existential obstacle to the business. If the monolith had been fundamentally wrong for the product, it would typically show its failure earlier and more dramatically.
>
> **Constraints that have likely changed:**
> Team size is the primary changed constraint. The 3-5 engineer operational simplicity argument weakens as headcount grows — not because monoliths are bad, but because the deployment coordination overhead grows with team size. The "we can't afford microservices ops overhead" argument was correct at 5 engineers and becomes less decisive at 20-40.
>
> **What three years of operation tells us:**
> The system has handled the business's growth so far. This is evidence that the original modular design has deferred the worst-case architectural failure scenarios. It does not tell us the system will scale smoothly to 40 engineers — it tells us the design has survived, which is meaningful but not determinative.
>
> **Risk of dismantling without understanding:**
> The primary risk is discarding implicit architectural decisions that are load-bearing. Modular monoliths often encode domain knowledge in their module boundaries — what is co-located, what is separated, what is shared — that a migration team may not respect. If a microservices migration extracts services along the wrong lines (e.g., by technical layer rather than business domain), it can produce a distributed system that is harder to reason about than the original monolith while delivering none of the deployment independence benefits.

**Takeaway:** The monolith's three-year survival is evidence that the original design made good decisions about domain boundaries. A migration that doesn't start from those boundaries — learning from them rather than replacing them — is likely to produce a worse architecture, not a better one. This reframes the migration question: if they migrate, the monolith's module structure should be the starting point, not something to be discarded.

---

### Stage 4: Hanlon's Razor — Reading the Room Without Attributing Bad Faith

**Why now:** Dev is managing a situation where two senior engineers have hinted they'll leave if they lose, the original monolith author has an identity stake in the outcome, and the team has been polarizing for months. There is a strong temptation to read this as political behavior — people protecting their positions, engineering arguments as cover for career interests.

Hanlon's Razor is the principle: don't attribute to malice what can be adequately explained by other causes. In a team conflict, the relevant extension is: don't attribute to bad faith what can be adequately explained by genuine belief, identity investment, or legitimate fear. This matters not because it changes the technical recommendation, but because it changes how Dev should run the resolution process. A process designed to work with people who believe they're right will produce different outcomes than a process designed to neutralize people who are being political.

**Prompt used:**

```text
You are a Hanlon's Razor analyst. Your job is to construct the most charitable, adequate explanation for the behavior of each party in a conflict — without dismissing the seriousness of the conflict.

Conflict: An engineering team is split over a microservices vs. modular monolith migration decision. Camp A (5 engineers, including 2 senior) argues for microservices and velocity improvement. Camp B (4 engineers, including the monolith's original author) argues for staying and improving the monolith. Two senior engineers in Camp A have hinted they may leave if the decision goes against them.

For each group, answer:
1. What is the most charitable, adequate explanation for their position that does not require attributing bad faith, politics, or self-interest?
2. What legitimate technical or professional fear might be driving their behavior, even if expressed in less-than-ideal ways?
3. What does each group need from the resolution process — beyond just winning the technical argument — in order to feel that the outcome is legitimate?
4. What specific behaviors in the resolution process would signal to each group that their concerns were genuinely heard?

Do not dismiss the genuine stakes. Two people may actually leave. The original author may feel their judgment is being repudiated. These are real human situations.
```

**AI Output (illustrative):**

> **Camp A (pro-microservices, including the potential leavers):**
>
> *Most charitable explanation:* These engineers have likely worked in environments where architectural debt was allowed to accumulate until it became genuinely painful, and they recognize early warning signs. The velocity frustrations they're experiencing are real. Senior engineers often develop strong architectural convictions because they've personally paid the cost of the wrong choice at scale. Their threat to leave may not be a negotiating tactic — it may be a genuine expression that they've evaluated their options and this decision feels like a signal about the kind of organization this is becoming.
>
> *Legitimate fear:* Being stuck on a platform that limits their growth as engineers and the company's growth as a business. Senior engineers who believe they're being overruled on a foundational technical question may also worry that the decision signals they won't have influence on future technical direction — which is a legitimate career concern.
>
> *What they need from the process:* To be heard on the technical substance, not just acknowledged. A decision that says "we appreciate your input but we're going the other way" is not sufficient. They need to see that their arguments engaged with seriously and that any decision against migration came from a rigorous process, not from inertia or deference to the original author.
>
> ---
>
> **Camp B (pro-modularization, including the original author):**
>
> *Most charitable explanation:* The original author has three years of evidence that this architecture works — because it has. Their position is not defensiveness; it is expertise. They understand the monolith's failure modes, its domain model, its implicit decisions, better than anyone else on the team. Their concern that microservices "fix the symptom not the cause" is technically serious and deserves engagement on the merits. The other Camp B members may share the author's diagnosis: the team's velocity problems are process and discipline problems, and a migration will impose operational costs without addressing the root cause.
>
> *Legitimate fear:* Having three years of careful engineering judgment repudiated by a decision driven partly by industry fashion rather than honest evaluation. This is a professional fear with real stakes — if the migration happens and struggles, it may not be attributed to the migration; it may be attributed to the original monolith.
>
> *What they need from the process:* Acknowledgment that the original architecture was a good decision for its time — not as consolation, but as a factual matter. And a process that takes the "diagnose before prescribing" argument seriously. If the velocity problems are diagnosed and the diagnosis points to the monolith's coupling, Camp B's strongest members will update their view. What they will not accept is a diagnosis-free prescription.

**Takeaway:** Both camps contain people acting from genuine technical conviction and legitimate professional fear. The resolution process needs to be designed to demonstrate rigorous engagement with both positions — not just reach a verdict. In particular: the two senior engineers who may leave are not primarily looking for a win; they're looking for a process they can respect. And the original author needs to see their diagnosis taken seriously, not bypassed.

---

### Stage 5: Dialectical Thinking — Finding the Synthesis

**Why now:** Dev has steelmanned both positions, done a first-principles diagnosis, understood the original architecture's logic, and modeled both camps without attributing bad faith. She now has enough to apply dialectical thinking: use the genuine tension between the two positions as raw material for a synthesis that neither camp originally proposed.

Dialectical thinking isn't compromise — it isn't splitting the difference between two positions. It's identifying what each position gets right, then asking what architecture of thought (or in this case, architecture of software and process) would capture those truths without carrying either position's failure modes.

**Prompt used:**

```text
You are a dialectical thinking engine. You do not split the difference between opposing positions — you find what each position gets right and synthesize a resolution that captures those truths.

Thesis (Camp A): The modular monolith creates velocity bottlenecks through deployment coupling. As the team grows to 40 engineers, this will worsen. Microservices enable independent deployment and reduce onboarding surface area.

Antithesis (Camp B): At this team's current scale, microservices introduce more operational complexity than the velocity problems they solve. The velocity issues are symptoms of modularization debt and process problems, not architectural coupling. The right answer is modularization improvement, not migration.

Context: 11-person team growing to 40. Three-year-old modular monolith. No microservices operational experience. Two senior engineers may leave if migration doesn't happen. CTO wants a recommendation in 10 days.

Step 1 — What does the thesis get right that the antithesis underweights?
Step 2 — What does the antithesis get right that the thesis underweights?
Step 3 — What is the underlying tension that both positions are responding to?
Step 4 — What synthesis — not compromise, but a new position — would capture the truths in both without carrying either's failure modes?
Step 5 — What does this synthesis require to be believed? What evidence or conditions would need to hold for it to be the right recommendation?
Step 6 — What explicit success criteria would allow both camps to evaluate, after a defined period, whether the synthesis was correct?
```

**AI Output (illustrative):**

> **What the thesis gets right (Step 1):**
> Deployment coupling is a real architectural constraint that worsens with team size. The senior engineers in Camp A are correct that there is a ceiling on the modular monolith's team scaling properties, and the question is whether you hit that ceiling at 20 engineers or 80. Their argument that migration is cheaper now than later is structurally sound — the question is whether "now" means "this quarter" or "before year-end."
>
> **What the antithesis gets right (Step 2):**
> Operational maturity is a prerequisite for microservices benefits. A team without distributed systems tooling, service mesh experience, or established DevOps practices will spend its first year of microservices managing operational complexity rather than shipping features. The antithesis is also correct that the velocity problem diagnosis has not been done rigorously — the assumption that architecture is the cause hasn't been isolated.
>
> **The underlying tension (Step 3):**
> Both camps are responding to a real scaling challenge but on different timescales. Camp A is thinking about what happens at 40 engineers; Camp B is thinking about what happens in the next six months. The tension is not microservices vs. monolith — it is "invest now for later scale" vs. "solve the actual current problem first." These are genuinely different decision frameworks, and neither is wrong as a general principle.
>
> **Synthesis (Step 4):**
> A staged extraction strategy: identify the one or two services in the monolith that have *both* genuinely different scaling and deployment requirements *and* clearly demarcated module boundaries already in the existing codebase. Extract those services first — not as a migration, but as a proving ground. This achieves several things simultaneously: it gives Camp A a real, scoped microservices extraction that begins building the team's operational muscle; it respects Camp B's concern by using the existing module boundaries as the extraction template rather than discarding the original architecture's domain knowledge; and it produces real operational evidence about whether the team can absorb microservices complexity before committing to a full migration.
>
> The remainder of the codebase stays on the monolith, but with a committed modularization improvement effort that directly addresses the velocity problems Camp B attributes to modularization debt. Both efforts run in parallel — the extraction and the modularization improvement — with explicit success criteria for each.
>
> **What this synthesis requires to be believed (Step 5):**
> The extraction services must be real, not token. They should be services that genuinely benefit from independent deployment — services with different release cadences, different scaling profiles, or different team ownership boundaries. A service extracted to satisfy the political need for a microservices "win" but without genuine deployment independence benefits will be evidence for Camp B that microservices introduce overhead without benefit.
>
> **Explicit success criteria (Step 6):**
> After six weeks of running both the extracted service and the modularization improvements in parallel: has the extracted service's independent deployment cadence increased relative to its previous deployment frequency in the monolith? Has the modularization improvement reduced the velocity problems that Camp B attributed to modularization debt, as measured by deployment lead time and PR review time? If both are positive, the synthesis was directionally correct. If the extraction produced only overhead, Camp B's position was right. If the modularization improvement moved the needle insufficiently, Camp A's position was right. Both outcomes are valuable.

**Takeaway:** The synthesis that emerges is not "microservices win" or "monolith wins" — it is a structured experiment that produces real evidence while both camps are still engaged and watching. The explicit success criteria are the most important part: they allow both camps to pre-commit to updating their beliefs based on outcomes rather than just waiting to see whose prediction is confirmed.

---

### Stage 6: Operator Mode — Turning the Synthesis Into an Executable Plan

**Why last:** Dev now has a synthesis recommendation. But a synthesis that exists only as a recommendation document will not resolve anything. The team conflict is partly fueled by the absence of a clear, structured process — the debate has been free-floating, which allows it to grow. Operator Mode translates the synthesis into a specific execution plan with owners, timelines, and defined decision points.

This is also the module that forces Dev to confront whether the synthesis is actually executable given the team's real constraints. A plan that requires six weeks of parallel development from a team that is already experiencing velocity problems needs to be honest about the resourcing trade-offs.

**Prompt used:**

```text
You are operating in Operator Mode.

Context: An engineering manager at a Series B SaaS company (11 engineers) needs to implement a resolution to a team conflict over microservices vs. modular monolith. The resolution involves: (a) identifying and extracting one to two services with genuine deployment independence benefits, (b) running a parallel modularization improvement effort on the remaining monolith, and (c) evaluating both efforts against explicit success criteria after six weeks. The CTO needs a recommendation in 10 days. Two senior engineers may leave if they feel the process was not rigorous.

Current state: Team is split, no structured process exists, both technical initiatives are undone, the CTO is waiting.

Desired state: In 10 days, a credible written recommendation to the CTO. In six weeks, enough operational evidence to make a confident architectural direction decision that both camps can accept as legitimate.

Produce:
1. The specific actions needed in the next 10 days to deliver a credible CTO recommendation
2. A structured 6-week experiment plan with owners, milestones, and decision gates
3. The explicit success criteria for both the extraction effort and the modularization effort — quantitative where possible
4. The process recommendation for managing the team through this: how do you bring both camps in without either feeling they've already lost?
5. Week 1 first actions. Name them specifically with owners.
```

**AI Output (illustrative):**

> **Next 10 Days — Delivering the CTO Recommendation:**
>
> Days 1-2: Dev runs individual conversations with key members of both camps — not to gather votes, but to understand each person's specific, technical concerns. Ask: "What would need to be true for you to update your position?" Document the answers. This conversation is the diagnosis; it will also be the first signal to both camps that this is a rigorous process.
>
> Days 3-4: Run a two-hour structured technical session with the full team. Agenda: (1) explicit agreement on what velocity problems the team is actually experiencing — not architectural causes, just symptoms and data; (2) identification of the two or three services in the existing codebase that have genuinely different deployment or scaling requirements. Goal: both camps contribute to the diagnosis and to the candidate service list. The original monolith author should lead the service identification session — their domain knowledge is an asset here, not a liability.
>
> Days 5-7: Draft the CTO recommendation. Structure: problem statement (what velocity problems exist, with data), diagnosis (what is known and what is unconfirmed about causes), proposed synthesis (staged extraction + modularization improvement), 6-week experiment plan with explicit success criteria, decision gate: at six weeks, the team will make a full architectural direction decision based on the experiment evidence.
>
> Days 8-10: Review draft with two representatives from each camp. Not for consensus — for accuracy. Both camps should be able to read the recommendation and say "this correctly characterizes our position." Then submit to CTO.
>
> ---
>
> **6-Week Experiment Plan:**
>
> *Extraction track (Weeks 1-6):* Owner: one senior engineer from Camp A (the most operationally experienced). Scope: extract one service, identified in the Day 3-4 session, that has a genuinely different release cadence or scaling profile. Success criteria: by Week 6, the extracted service has been deployed independently at least twice; deployment lead time for that service is at least 40% lower than its average deployment lead time as part of the monolith; no increase in production incidents attributable to the extraction.
>
> *Modularization track (Weeks 1-6):* Owner: original monolith author, with one additional engineer. Scope: address the two or three highest-friction modularization gaps identified in the Day 3-4 session. Success criteria: by Week 6, PR review time for the addressed modules has decreased by at least 25%; onboarding documentation for new engineers covers the improved modules; no regression in deployment reliability.
>
> *Week 6 Decision Gate:* Full team session. Both track owners present results against success criteria. Dev facilitates. Decision: (a) proceed with broader extraction plan, (b) continue modularization with extraction paused, or (c) neither initiative succeeded — escalate to CTO for a different approach. Both camps pre-commit now to treating this as a genuine evidence-gathering exercise.
>
> ---
>
> **Process Recommendation — Bringing Both Camps In:**
>
> The framing of the 6-week experiment must be explicit: this is not a delay tactic, and it is not a compromise. It is a rigorous approach to a genuine diagnosis problem. Camp A should understand that the extraction track is real — a real service, real independent deployment, real evidence. Camp B should understand that the modularization track is real — their diagnosis is being taken seriously and tested, not dismissed. Both camps should be invited to define the success criteria, not just told what they are. Criteria that both camps helped write are harder to dismiss after the fact.
>
> The two senior engineers who may leave should be told directly: "Your architectural concerns are being taken seriously enough that we're running a real experiment rather than making a decision by authority. If the extraction demonstrates the benefits you're describing, we will move forward with a broader migration plan. If it doesn't, we will need to update our view together."
>
> ---
>
> **Week 1 First Actions:**
>
> 1. Dev: Schedule individual 30-minute conversations with all 11 engineers — framed as "I want to understand your specific technical concerns before I write the CTO recommendation." Owner: Dev. By end of Week 1.
>
> 2. Dev + original monolith author: Jointly identify which two or three services in the existing codebase are the best candidates for extraction, based on domain boundaries, deployment frequency, and scaling profile. Owner: Dev with original author as lead. By Day 4.
>
> 3. Dev: Draft experiment success criteria document for team review. The document should state, explicitly: "At Week 6, we will use these criteria to make a direction decision. We are asking both camps to pre-commit to treating the results as genuine evidence." Owner: Dev. Draft by Day 6, team review by Day 8.

**Takeaway:** The operator plan reveals that the most important actions in the first 10 days are process actions, not technical ones. The individual conversations and the structured diagnosis session are what will determine whether the 6-week experiment is accepted as legitimate by both camps — or whether it's perceived as a managed delay. The sequence of actions matters as much as the actions themselves.

---

## Synthesis

**Recommendation to the CTO: A staged, measured extraction with explicit exit criteria — and a structured team process that neither camp can dismiss as pre-decided.**

The recommendation that emerges from this analysis is not a winner in the microservices vs. monolith debate. It is a structured way of getting to an answer that the team will actually accept, while producing real technical evidence rather than just restating the debate.

**The technical recommendation:**

Extract two services from the existing monolith — specifically, services identified through collaboration with the original author that have genuinely different deployment cadences or scaling profiles and that correspond to existing module boundaries. These are not token extractions; they are chosen because they are the cases where the microservices value proposition is strongest and the extraction cost is lowest. The remainder of the codebase stays on the monolith during a parallel modularization improvement effort.

After six weeks, the team evaluates both efforts against pre-agreed success criteria. If the extraction demonstrated deployment independence benefits and the team's operational capacity absorbed the overhead, a broader extraction plan proceeds. If the extraction created more operational pain than benefit, the monolith improvement track demonstrated its value, and the architectural direction is reaffirmed. There is an explicit commitment to rollback criteria: if the extracted services are not meeting their success criteria at Week 6 and the team is spending more time on extraction overhead than on product work, the extraction is paused and reviewed before proceeding.

**The team-process recommendation:**

The technical recommendation will not work without the process recommendation, and the process recommendation is at least as important as the technical one.

The team needs to run a pre-mortem before the experiment begins — not a technical pre-mortem, but a relational one. Dev should name the dynamic explicitly in a team session: "We have two camps with strong views and genuine technical arguments. We also have personal stakes in this decision. I want us to separate those two things. For the next six weeks, we are in evidence-gathering mode. I am asking everyone to pre-commit to updating their view based on what we find." This is not a feel-good exercise; it is a public commitment that changes the social stakes of updating.

The success criteria should be written by both camps, not handed down. Criteria that both camps helped define cannot later be dismissed as rigged. This takes an extra day or two in the first week; it is worth it.

Both camp leads should be given ownership of their respective tracks. The senior Camp A engineer who is most operationally experienced should own the extraction track. The original monolith author should own the modularization track. This is not appeasement — it is correct resource allocation (both people have the most relevant expertise for their respective tracks) and it creates investment in both efforts succeeding rather than one proving the other wrong.

The two engineers who have hinted they may leave should be spoken to individually before the CTO recommendation is submitted. Not to guarantee an outcome, but to make sure they understand the process: "Your concerns are serious enough that we're running a real experiment. If you believe the extraction benefits are real, help me make the extraction track succeed."

**What this recommendation is explicitly not:**

It is not a delay. The 6-week timeline is the minimum period to generate genuine operational evidence. Shorter would be theater.

It is not a compromise where both camps get half of what they want. The extraction track could end with a full migration plan; the modularization track could end with the monolith reaffirmed. Both outcomes are available based on evidence.

It is not a management decision imposed from above. The CTO should endorse the process, not pick a winner. A CTO who picks a winner in this debate without running any process will have two engineers leave anyway — possibly from both camps.

---

## Key Takeaways

- **Team conflicts have a technical layer and a psychological layer; a recommendation that addresses only one will fail on the other.** Camp A's frustration is partly about architecture and partly about having their technical judgment respected by the organization. Camp B's resistance is partly about operational concerns and partly about the threat of having three years of careful work dismissed. A resolution that is technically correct but doesn't account for these dynamics will be rejected, worked around, or complied with resentfully. None of those outcomes is a resolution.

- **Steelmanning before deciding is not optional when the stakes include people leaving.** If the two senior engineers read Dev's recommendation and find that their position was represented weakly or dismissively, the recommendation becomes about them vs. the process, not about the architecture. Steelmanning on paper, before deciding, is the work that makes the decision feel legitimate even to the people who don't get their first choice.

- **Team conflicts are usually about identity and trust as much as technical merit; modules that ignore the human dimension will produce recommendations that don't actually resolve anything.** The Hanlon's Razor module is the one most likely to be skipped — it feels soft compared to first-principles reasoning or dialectical synthesis. Skip it and the plan lands on a team that doesn't trust the process, which means the plan doesn't work regardless of how technically correct it is.

- **Chesterton's Fence applies to organizational artifacts as much as software.** The monolith's three-year survival is evidence; the original author's defense of it contains domain knowledge. A migration that doesn't start from those module boundaries as a resource — rather than discarding them as legacy — is likely to reproduce the same domain model problems in distributed form.

- **Explicit success criteria, agreed on in advance by both camps, are the mechanism that makes a resolution durable.** Without them, both camps will interpret the experiment's results through their prior beliefs. With them, the experiment produces evidence rather than ammunition. The criteria also protect Dev: if the experiment concludes and one camp claims the criteria were unfair, the record shows they helped write them.

- **The synthesis recommendation should be uncomfortable for both camps in small ways.** A synthesis that both camps immediately love is probably a compromise, not a synthesis — it gives each side something without forcing them to update their beliefs. The recommendation here is uncomfortable for Camp A (extraction, not full migration, and explicitly contingent) and uncomfortable for Camp B (the extraction track is real, not stalled). That discomfort is a feature: it means both camps have skin in making their track succeed.

---

## Adapt This Example

**Hiring debates (e.g., senior hire vs. promote from within):** Run the same module sequence. Steelman both positions — "senior hire brings external perspective" and "internal promotion maintains culture and rewards loyalty" both have real arguments. First principles will strip the debate down to what the role actually requires. Dialectical thinking will often produce a synthesis: a structured promotion path with specific capability milestones, and an external senior hire for a different gap. The operator plan becomes a hiring and development timeline. The team-process dimension is different: whose advice was dismissed in the decision matters to morale.

**Prioritization disputes (e.g., tech debt vs. feature velocity):** The Chesterton's Fence module is especially valuable here — tech debt exists for reasons (usually: the team was moving fast under constraints that were real). First principles reframes the dispute: the question is not "tech debt vs. features" but "what is the actual cost of the debt, and does it exceed the opportunity cost of addressing it now?" Dialectical synthesis often produces a structured debt reduction allocation with explicit velocity impact tracking.

**Build vs. buy fights:** First principles is the entry module — "build vs. buy" is almost always the wrong frame; the right frame is "what capability do we actually need, at what level of customization, maintained by whom?" Steelmanning is essential because the build camp and the buy camp each have genuine expertise the other lacks. The synthesis is typically: buy a base, extend at the boundary, define what you will never customize.

**Founder disagreements (e.g., product direction, market focus):** The Hanlon's Razor module does the most work here — founder conflicts carry years of relationship history and are at high risk of being read as bad faith when they are actually genuine disagreements. The dialectical synthesis must produce a path that doesn't require one founder to publicly reverse their position, because that dynamic creates resentment that outlasts the specific decision. The operator plan needs to include a communication framework, not just a technical plan.
