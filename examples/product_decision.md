# Example: Product Decision — Build the Salesforce Integration?

---

## Scenario

A growth-stage B2B SaaS company ($12M ARR, Series B, ~80 employees) is facing a classic roadmap forcing function. Mid-market ops teams — their core segment — have been asking for a native Salesforce integration for two quarters. The CEO wants it on the next sprint. The CTO thinks it's a trap. The PM has three weeks to make a recommendation.

The proposed integration would take approximately 4 engineer-months to build and maintain. The team has 6 engineers. A customer analysis shows that roughly 20% of the active customer base actually uses Salesforce — though that number rises significantly among enterprise prospects, which is where the company is betting its 2025 go-to-market. Building this would consume two-thirds of one engineer's year, or could be spread across the team in Q3.

This is not a slam-dunk either way. The CEO is not wrong: Salesforce requests are loud, and losing deals over missing integrations is real. But the CTO has a point too: 4 engineer-months is not a rounding error at this stage, and the data doesn't back up the demand signal as strongly as the noise suggests.

---

## Modules Used

- `problem_decomposition/issue_tree.md` — decompose the decision into its real sub-questions before treating it as a yes/no
- `decision_models/prioritization_engine.md` — score the integration against competing roadmap options on a consistent rubric
- `frameworks/second_order_effects.md` — trace what happens downstream if the integration is built (or not built)
- `decision_models/opportunity_assessment.md` — evaluate whether the Salesforce integration is actually a real opportunity or a FOMO response
- `mental_models/opportunity_cost.md` — name what is explicitly given up by committing 4 engineer-months to this
- `critique_loops/blind_spot_analysis.md` — audit the full analysis for assumptions the PM might be too close to the problem to see

---

## Walkthrough

### Stage 1 — Problem Decomposition

**Module:** `problem_decomposition/issue_tree.md`

**Why first:** Before scoring options, the PM needs to know what question is actually being answered. "Should we build the Salesforce integration?" is not a well-formed question. It bundles together several distinct sub-questions that have different answers — and answering the right one determines everything downstream.

**Prompt (filled in):**

```text
You are a structured problem decomposition engine using an issue tree.

Top-level question: Should we build a native Salesforce integration?

Context: B2B SaaS product, $12M ARR, 6 engineers, Series B. The integration would take ~4 engineer-months. Approximately 20% of our active customers use Salesforce. The company's 2025 go-to-market bet is the enterprise segment, where Salesforce adoption is higher. The CEO wants it built; the CTO is skeptical; a recommendation is due in 3 weeks.

Break this top-level question into its component sub-questions using a mutually exclusive, collectively exhaustive issue tree. For each branch, list the data or analysis needed to answer it. Identify which sub-question is the crux — the one whose answer most determines the top-level decision.
```

> **Issue tree output:**
>
> **Branch 1: Is there real demand, or loud demand?**
> - Sub-questions: What percentage of active customers have requested this? What percentage actually use Salesforce vs. mention it? Are the requesting customers in our target segment or outliers? Have we lost deals specifically due to this gap, and how many?
> - Data needed: CRM deal-lost reasons, support/feature request tagging, customer segment breakdown
>
> **Branch 2: Is this a build problem or a buy/partner problem?**
> - Sub-questions: Does a good enough integration already exist via Zapier, Make, or a native Salesforce connector marketplace? What would a lightweight API-based connector cost to ship vs. a full native integration? Could a third-party integration layer (e.g., Merge, Tray.io) reduce the build cost substantially?
> - Data needed: Integration partner research, cost of third-party middleware, API capability audit
>
> **Branch 3: Is the 4-engineer-month estimate accurate?**
> - Sub-questions: Does this estimate include ongoing maintenance and Salesforce API version support? What is the scope of "native" — bidirectional sync, webhooks, field mapping UI? Who owns it post-launch?
> - Data needed: Engineering scoping breakdown, Salesforce API complexity audit
>
> **Branch 4: What is the strategic timing?**
> - Sub-questions: If the enterprise bet is 2025 H2, does the integration need to be live before that sales push, or after? Is there a minimum viable version that satisfies enterprise buyers for pilots?
> - Data needed: Sales pipeline milestone dates, enterprise deal cycle length
>
> **Crux sub-question:** Branch 2 — whether this is a build problem or a buy/partner problem. If a lightweight integration covering 80% of the use case can be shipped in 1 engineer-month instead of 4, the decision space changes completely. The correct question isn't "build or not" — it's "what level of investment actually satisfies the demand?"

**Takeaway:** The PM started with a binary yes/no. The issue tree reveals it's actually a scoping and make-vs-partner question. This reframe will carry through every subsequent module.

---

### Stage 2 — Prioritization Engine

**Module:** `decision_models/prioritization_engine.md`

**Why here:** The PM needs to compare the Salesforce integration against the other roadmap options it would displace. Without explicit scoring, the CEO's enthusiasm and the loudness of customer requests will act as an implicit weighting system — which is not the same as a good weighting system.

**Prompt (filled in):**

```text
You are a prioritization engine. Your job is to produce a defensible, scored ranking of the options below.

Options to prioritize:
1. Full native Salesforce integration — bidirectional sync, field mapping UI, webhook support. Estimated 4 engineer-months.
2. Lightweight Salesforce connector — read-only data pull via API, basic field mapping, no UI. Estimated 1 engineer-month.
3. Enterprise audit logging and permission controls — a hard requirement for two enterprise prospects currently in late-stage pilots.
4. Bulk import/export workflow — requested by 40% of active customers in the last NPS cycle, reduces churn risk in the mid-market segment.
5. Performance and reliability improvements — current p99 latency is 4.2s on core workflows; target is sub-1s. Affects all customers.

Scoring criteria (rate each option 1–10):
- Impact: How much value does this create if it succeeds? (1 = marginal, 10 = transformative)
- Effort: How hard is this to execute? (1 = very hard/costly, 10 = easy/cheap — note: inverted so higher = better)
- Urgency: How time-sensitive is this? (1 = no urgency, 10 = must act now)
- Strategic fit: How aligned is this with becoming the enterprise ops platform by end of 2025? (1 = tangential, 10 = core)

Weights: Impact 35%, Effort 25%, Urgency 20%, Strategic fit 20%.

Score each option, calculate weighted scores, rank them, and flag any strategic fit traps.
```

> **Scoring table:**
>
> | Option | Impact | Effort | Urgency | Str. Fit | Weighted Score |
> |---|---|---|---|---|---|
> | Enterprise audit/permissions | 9 | 6 | 9 | 10 | **8.45** |
> | Performance improvements | 8 | 5 | 8 | 8 | **7.45** |
> | Bulk import/export | 7 | 7 | 6 | 6 | **6.65** |
> | Lightweight Salesforce connector | 6 | 8 | 5 | 7 | **6.50** |
> | Full native Salesforce integration | 7 | 2 | 5 | 7 | **5.60** |
>
> **Justifications:**
>
> 1. Enterprise audit/permissions (8.45): Two active enterprise deals in late-stage pilot explicitly require this. The strategic fit is near-perfect — blocking deals in the exact segment the company is betting on. No other option has this combination of urgency and alignment.
>
> 2. Performance improvements (7.45): Affects 100% of customers; current p99 latency degrades retention and NPS silently. The cost is medium but the compounding benefit — reduced churn, better word of mouth, unblocked enterprise demos — is high.
>
> 3. Bulk import/export (6.65): Addresses 40% of the customer base with a clear churn-risk mechanism. Good effort score suggests it is underpriced on the roadmap given its reach.
>
> **Lowest ranked — Full native Salesforce integration (5.60):** Despite narrative importance, the effort score (2/10 reflecting its 4-engineer-month cost) pulls the weighted score below lightweight options. The strategic fit is real but not differentiated enough from the lighter-weight alternative to justify the full investment.
>
> **Strategic fit flag:** The full native integration is not a trap — it is strategically aligned — but it is overpriced relative to its alternatives given the lightweight connector scores nearly as well at a fraction of the cost.

**Takeaway:** Explicit scoring surfaces that the full integration doesn't compete well against its own lightweight version and against genuinely urgent items. The CEO's intuition is directionally right (Salesforce matters), but the scoring suggests the wrong execution path.

---

### Stage 3 — Opportunity Assessment

**Module:** `decision_models/opportunity_assessment.md`

**Why here:** The PM needs to separate signal from FOMO. Salesforce requests feel urgent, but "opportunity" and "urgency" are not the same thing. This module pressure-tests whether the full integration is a real opportunity or a vocal minority distorting the signal.

**Prompt (filled in):**

```text
You are an opportunity assessment engine.

Opportunity: Build a full native Salesforce integration (bidirectional sync, field mapping UI, webhook support) for a B2B SaaS product serving mid-market and enterprise ops teams.

Your context: Series B company, $12M ARR, 6-person engineering team. Current active customer base: ~20% use Salesforce. Enterprise segment (where Salesforce penetration is ~60-70%) is the 2025 strategic bet. Two enterprise prospects in late-stage pilots. Estimated cost: 4 engineer-months.

Evaluate across: asymmetry, timing, unfair advantage, strategic alignment, reversibility, and cost of inaction.
```

> **Asymmetry:**
> If it works (enterprise adoption accelerates): realistic upside over 18 months is 2–4 new enterprise deals unblocked, at an estimated $40–80k ACV each, plus reduced churn risk in Salesforce-using mid-market accounts. Estimated incremental revenue: $80k–$320k over 18 months.
> If it fails to drive adoption: 4 engineer-months gone, integration carries ongoing maintenance load (~0.5 engineer-months/year), and the team still hasn't shipped the enterprise permissions that are blocking active deals.
> Upside/downside ratio: approximately 2:1 in the optimistic case. Below the 3:1 threshold that would make this clearly worthwhile.
>
> **Timing:**
> The enterprise push is 2025 H2. The integration would need to be live and stable by then — so build start would need to be Q2 at the latest to allow for QA and iteration. The window is real but not closing in the next 90 days.
> Waiting 3 months: low cost if the lightweight connector hypothesis is validated in the meantime.
> Waiting 12 months: misses the enterprise push window and would need to be rebuilt as a higher-fidelity integration anyway.
>
> **Unfair Advantage:**
> Weak. Salesforce has a mature connector ecosystem. The integration itself doesn't create a moat — competitors can replicate it. The advantage is table-stakes entry into enterprise deals, not a differentiator. This integration is a qualifier, not a winner.
>
> **Strategic Alignment:** COMPLEMENTARY. It supports the enterprise bet without being the core capability that will win or lose enterprise deals. The core differentiator is the product's native workflow intelligence — the Salesforce integration is plumbing.
>
> **Reversibility:**
> Low. Once built, the integration creates an ongoing maintenance obligation and implicit commitment to Salesforce-using customers. Deprecating it later would generate significant customer backlash and likely deal risk.
>
> **Cost of Inaction:**
> Moderate. Some enterprise deals will not close without it. However, the two deals currently in late-stage pilots have not cited Salesforce integration as a blocker — they've cited permissions and audit logging. The loud Salesforce requests are coming from mid-market accounts, not the enterprise segment the integration is supposed to unlock.
>
> **Verdict:** PURSUE CONDITIONALLY. The opportunity is real but the scope is wrong. The full 4-engineer-month build is not justified by current pipeline evidence. A conditional pursuit — validated through the lightweight connector path — preserves optionality without abandoning the opportunity.
>
> **Single most important unanswered question:** Have any enterprise prospects in active pipeline explicitly stated that the absence of a native Salesforce integration is a deal-breaker, or is the team inferring this from mid-market noise?

**Takeaway:** The integration is a real opportunity but a weak one relative to its cost. The conditional pursuit path — start lightweight, validate demand — is the rational path. The question the PM needs answered before escalating is whether any specific deal is actually blocked by this gap.

---

### Stage 4 — Second-Order Effects

**Module:** `frameworks/second_order_effects.md`

**Why here:** The PM now has a directional recommendation forming. Before finalizing it, running the second-order effects check on both paths — build full vs. build lightweight — will surface the downstream dynamics that pure scoring misses.

**Prompt (filled in):**

```text
You are a second-order effects analyst.

Decision or action to analyze: Build a lightweight Salesforce connector (1 engineer-month) rather than the full native integration (4 engineer-months), as the initial response to customer demand and enterprise pipeline needs.

Context: B2B SaaS, $12M ARR, Series B, 6 engineers. Enterprise is the 2025 strategic segment. ~20% of active customers use Salesforce. The CEO expected a full integration. The lightweight connector would cover basic API-based data sync without a full UI or bidirectional webhook system.

Analyze first-, second-, and third-order effects of choosing the lightweight path. Identify the most dangerous downstream effect and the most valuable unexpected upside.
```

> **First-order effects:**
> 1. Engineering saves approximately 3 engineer-months, which can be redirected to enterprise permissions and performance work.
> 2. A working Salesforce connector ships ~2 months earlier than the full integration would.
> 3. Some customers who requested the integration will be satisfied; others who expected a full bidirectional sync will be disappointed.
> 4. The PM's recommendation diverges from the CEO's stated preference, creating a management alignment challenge.
>
> **Second-order effects:**
> - From (1): The enterprise permissions feature ships before the 2025 H2 enterprise push, directly unblocking the two active late-stage deals. These deals close (or have a cleaner path to closing).
> - From (2): Early enterprise prospects get to test the lightweight integration during pilots — this is real-world validation of whether the full integration is actually needed, at near-zero additional cost.
> - From (3): Customer segment behavior splits visibly — Salesforce-light mid-market accounts accept the lightweight path; power users escalate, making the "who really needs this" question empirically answerable.
> - From (4): If the CEO is not bought in, the recommendation may be overruled or undermined in execution, wasting the analysis and creating a lose-lose: no full integration built, no lightweight connector prioritized either.
>
> **Third-order effects:**
> - If the lightweight connector validates demand: the team has a clear, evidence-backed case for scoping and resourcing the full integration in 2026 — with real usage data to justify it. This is a stronger position than building now on assumptions.
> - If the CEO overrules without engaging the analysis: the full integration gets built, the enterprise permissions are delayed, the late-stage deals stall, and the CTO's skepticism is vindicated — but no one learns the right lesson because the decision process was bypassed rather than corrected.
>
> **Most dangerous effect:** CEO misalignment leading to a decision-by-authority that skips the analysis. This doesn't invalidate the recommendation — it's a stakeholder management risk, not a technical one. The PM needs to bring the CEO into the reasoning, not just deliver a verdict.
>
> **Most valuable unexpected upside:** The lightweight connector as a market research instrument. Real usage data on who actually connects, what fields they sync, and how often they access the integration is worth more than any pre-build survey. It transforms an assumption-heavy decision into an evidence-based one.

**Takeaway:** The biggest risk to the correct decision is not the technical choice — it's managing the CEO's expectation that a full integration was coming. The recommendation must be presented with the CEO's underlying concern (winning enterprise) at the center, not just the cost-efficiency argument.

---

### Stage 5 — Opportunity Cost

**Module:** `mental_models/opportunity_cost.md`

**Why here:** Opportunity cost is the most systematically underweighted variable in roadmap decisions. The question is never just "is this worth building?" — it's "what is this worth building *instead of*?" Making the tradeoff explicit is the PM's core job.

**Prompt (filled in):**

```text
You are an opportunity cost analyst.

Decision: Allocate 4 engineer-months to building a full native Salesforce integration.

Explicit alternatives that would be displaced:
- Enterprise audit logging and permissions controls (needed for 2 active late-stage deals; estimated 1.5 engineer-months)
- Performance improvements reducing p99 latency from 4.2s to sub-1s (affects 100% of customers; estimated 2 engineer-months)
- Bulk import/export workflow (requested by 40% of active customers; estimated 1.5 engineer-months)

Context: 6-person engineering team. Q3 and Q4 are the windows before the 2025 H2 enterprise push. Every engineer-month committed to Salesforce is an engineer-month not available for the above.

Analyze:
1. What is the realistic value of each displaced alternative, in concrete terms?
2. What is the cost of delay for each — what specifically gets worse if it ships 4 months later?
3. Produce a total opportunity cost statement: what is given up by building the full integration now?
```

> **Value of displaced alternatives:**
>
> Enterprise permissions (1.5 months): Directly unblocks two deals in active late-stage pilots. Estimated combined ACV: $90k–$120k. Without this, both deals are likely to stall or choose a competitor with better enterprise controls. These are known, named accounts with proposals in flight.
>
> Performance improvements (2 months): Current 4.2s p99 latency is creating a consistent friction point in enterprise demos and is cited in support tickets. Research consistently shows that SaaS products with latency above 3s see measurably higher churn in ops-tool categories. Delayed for 4 months means the 2025 H2 enterprise push launches with a product that demos poorly under load.
>
> Bulk import/export (1.5 months): 40% of active customers have flagged this. Mid-market churn often comes from low-engagement accounts who never fully onboarded. This feature directly addresses the adoption gap. Delayed 4 months means another quarter of mid-market churn running at the current rate.
>
> **Cost of delay:**
> - Enterprise permissions: the two active deals may close in the next 60-90 days — either for or against. Delay past that window is not a delay; it's a loss.
> - Performance: every enterprise demo run before the improvement ships is a demo running against a handicap.
> - Bulk import/export: roughly one quarter of churn risk that could have been addressed.
>
> **Total opportunity cost statement:**
> Building the full Salesforce integration in Q3 does not just cost 4 engineer-months. It costs: a high-probability shot at closing two enterprise deals worth $90k-$120k combined ACV, a more competitive product posture entering the 2025 enterprise push, and meaningful mid-market churn reduction. Against an integration that may or may not be the reason enterprise deals will close — and for which a cheaper alternative exists. The opportunity cost of the full integration is approximately $90k-$120k in near-term ARR plus the strategic risk of entering the enterprise push with known product gaps unaddressed.

**Takeaway:** When opportunity cost is made this explicit, the full integration case requires a very high confidence that it will directly close deals — confidence the current pipeline data does not support.

---

### Stage 6 — Blind Spot Analysis

**Module:** `critique_loops/blind_spot_analysis.md`

**Why last:** The PM has now run five modules and has a clear directional view. That's exactly when blind spot analysis is most valuable — not when the thinking is half-formed, but when there's a coherent recommendation that might be wrong in ways that feel invisible because the reasoning has been consistent throughout.

**Prompt (filled in):**

```text
You are a blind spot analyst. Your job is to find what the analyst is not seeing — the assumptions, framings, and perspective gaps that a thorough analysis can still miss.

Analysis to audit: A PM recommends building a lightweight Salesforce connector (1 engineer-month) rather than a full native integration (4 engineer-months), on the grounds that: (a) only 20% of active customers use Salesforce, (b) enterprise permissions is a more urgent blocker for active deals, (c) a lightweight connector validates demand before committing full resources, and (d) opportunity cost of the full integration is too high given the alternatives displaced.

Context: B2B SaaS, $12M ARR, Series B. CEO favors full integration. CTO skeptical. PM recommending lightweight path.

Surface the assumptions this analysis might be getting wrong, the perspectives that haven't been consulted, and any framing traps that make the lightweight recommendation feel more certain than it should be.
```

> **Potential blind spots:**
>
> 1. The 20% Salesforce number may be measuring the wrong thing. "Customers who use Salesforce" and "customers who would use a Salesforce integration" are not the same. If the integration is missing, Salesforce users may have stopped mentioning it because they've given up — not because they don't care. The 20% could be a floor, not a ceiling.
>
> 2. The CEO's position has not been adequately engaged. The CEO wants the full integration. He may know something the PM doesn't — a specific enterprise conversation, a competitor that recently shipped this, a board expectation. The analysis has treated "CEO wants it" as noise to overcome rather than a signal to interrogate. What is the CEO's actual evidence?
>
> 3. The lightweight connector may create worse outcomes than doing nothing. If the lightweight version ships and underperforms (slow, limited, buggy), it could poison the well for the full integration. Enterprise buyers who evaluate the lightweight version and find it inadequate may form a negative impression that is harder to overcome than no integration at all.
>
> 4. Salesforce's own ecosystem is a moving target. Salesforce releases major API changes regularly. A team that builds a lightweight connector in engineer-month 1 will spend unexpected maintenance time in months 4-8 when Salesforce updates its API. The "1 engineer-month" estimate may systematically undercount lifecycle cost.
>
> 5. The PM is optimizing for now. The analysis correctly weights the present pipeline, but if the enterprise bet succeeds in 2025 H2, the team will be selling to Salesforce-heavy organizations at scale. Not having a full integration at that point will be a larger problem than it is today — and a 4-month build started 6 months later is a 4-month build on an overloaded team. Building now, while the team has capacity, might actually be the right call on timing even if it doesn't score highest today.

**Takeaway:** The blind spot check surfaces two items that genuinely change the recommendation: the CEO's signal deserves a direct conversation before the PM issues a verdict, and the lightweight-connector-as-poison-the-well risk needs to be explicitly addressed in the recommendation itself.

---

## Synthesis

Running six modules on this decision does not produce the obvious answer — it produces a better-shaped question with a non-obvious answer.

The naive binary is: build the full integration (CEO position) or don't build it (CTO position). Both are wrong.

The analysis points to a third path: **build a minimum viable integration — scoped to read-only data sync and field mapping, estimated at 1 engineer-month — but design it explicitly as a staged commitment with a defined upgrade trigger.**

Specifically:

**What to do:**
1. Ship a lightweight Salesforce connector in Q3 (~1 engineer-month). Scope: read-only sync of key contact/account fields, configurable field mapping, no bidirectional webhook. Position it as "Salesforce data in your workflow" not "full CRM sync."
2. Use the lightweight connector as a demand validation instrument. Instrument it: track how many customers connect, what fields they map, how frequently they sync. Set a threshold: if 35%+ of enterprise trial accounts connect within 60 days of launch, green-light the full integration for Q1 2026.
3. In parallel, ship enterprise audit logging and permissions in Q3 (~1.5 engineer-months). This unblocks the two active enterprise deals and positions the company for the H2 enterprise push.
4. Use the remaining engineering capacity in Q3/Q4 on performance improvements and bulk import/export.

**Why this isn't obvious without the modules:**

The issue tree revealed that "build or not" was the wrong question — the right question was "what level of investment is justified?" Without that reframe, the PM would have spent three weeks arguing about the full integration instead of designing a staged path.

The opportunity assessment gave concrete numbers to the asymmetry calculation. The full integration's upside/downside ratio was approximately 2:1 — below the decision threshold — but the lightweight path's ratio is approximately 6:1 (1 engineer-month cost against meaningful optionality and real demand signal).

The blind spot analysis added the staged upgrade trigger — which the PM would not have included if they'd stopped at five modules. The risk of a lightweight connector creating a negative first impression in enterprise trials is real; solving for it requires making the upgrade path explicit and time-boxed rather than indefinite.

The CEO gets a genuine answer to his underlying concern (winning enterprise), not a "not now." The CTO gets the engineering discipline they were advocating for. The PM gets a defensible recommendation grounded in evidence rather than authority.

**Recommendation to the executive team:** Ship a lightweight Salesforce connector in Q3. Instrument it rigorously. Commit now that if 35%+ of enterprise trial accounts activate it within 60 days of launch, the full native integration goes on the Q1 2026 roadmap with full engineering support. Use the freed capacity in Q3/Q4 to ship the enterprise controls that will actually unblock revenue this year.

This is the answer that a CEO-says-yes, CTO-says-no, binary framing would never produce.

---

## Key Takeaways

- **Module sequencing matters as much as module selection.** Running the issue tree first changed the question every subsequent module was answering. Starting with the prioritization engine would have scored the wrong options.

- **The synthesis recommendation was not visible until after the blind spot analysis.** The staged-commitment structure with a defined upgrade trigger emerged specifically from the risk the blind spot module surfaced (lightweight connector as poison-the-well). Don't skip the critique loop modules just because the directional answer feels clear.

- **Opportunity cost must be made explicit and concrete to be usable.** Abstract statements like "this is a large investment" don't move stakeholders. Specific statements like "this displaces two active deals worth $90-120k in ACV" do. The mental model module did this work.

- **Second-order effects reveal stakeholder dynamics, not just technical consequences.** The most important downstream finding from that module was not engineering-related — it was that CEO misalignment could cause a worse outcome than either original option. A recommendation that is analytically correct but organizationally undeliverable is not actually a recommendation.

- **The CEO's signal is data, not noise.** The blind spot analysis was the only module that directly challenged the PM's framing of the CEO's preference as something to overcome. In hindsight, the correct first action was to ask the CEO what evidence he was responding to — that might have changed the shape of the analysis from the start.

- **MindForge is most valuable when used to find the third option.** The CEO/CTO binary was a false choice. The staged commitment path was the real answer, and it was only findable by running enough structured analysis to see past the framing the two most senior people in the room had already locked themselves into.

---

## Adapt This Example

This walkthrough is designed to be a template for any high-stakes roadmap decision where a binary choice is being forced before the real options have been surfaced.

**To apply this to your own decision:**

1. Replace the Salesforce integration with your specific feature or initiative. Keep the same module sequence — issue tree first, then scoring, then opportunity assessment, effects, cost, and critique.

2. Feed real numbers into the prioritization engine. The most common mistake is scoring without specifics. "Impact: 7" means nothing without a one-sentence justification that references actual customers, deals, or retention data.

3. Do not skip the blind spot analysis because you feel confident. Confidence is exactly when blind spots are most dangerous. Run it on the final recommendation, not on early drafts.

4. Adapt the staged commitment structure to your context. The lightweight-then-full path worked here because the build was separable. Not every decision has this property — but many do, and most teams don't look for it because they're anchored to the full-scope framing from the start.

5. Use the synthesis section as a forcing function. Before writing it, check whether your recommendation could have been reached without running the modules. If yes, the modules didn't do their job — go back and run them more honestly.

The goal is not a recommendation your stakeholders will agree with. The goal is a recommendation you can defend at the level of evidence and logic that would survive the challenge of someone who really wants to disagree with you.

That standard requires the kind of structured analysis this walkthrough demonstrates.
