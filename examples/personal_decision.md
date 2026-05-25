# Example: Personal Decision — Take the Startup Offer?

---

## Scenario

Maya is 31 years old, a senior software engineer at a large stable tech company earning $245K (base, bonus, and RSUs). She has strong relationships with her team, a predictable 45–50 hour workweek, and 18 months until her largest RSU cliff — the one she's been waiting on for two years. A close former colleague has invited her to join his 3-person AI startup as employee #1 and founding engineer. The offer is $130K base plus 1.5% equity; the company has $1.8M in seed funding, roughly 14 months of runway, and no paying customers yet, building a developer-tooling product. She has $90K in savings, no kids, a partner who is supportive but quietly anxious about the income drop. She has 14 days to decide.

This is the kind of decision where spreadsheets break down. The numbers are computable — you can model equity scenarios, calculate the RSU opportunity cost, and stress-test runway math — but the reason the decision is hard is not the math. It's the framing. Which frame you use to look at this choice determines the answer before the analysis begins. MindForge's job here is to force the right frames into view, in the right order, before Maya commits to either path.

---

## Modules Used

- `decision_models/regret_minimization.md` — centerpiece; provides the long-horizon frame that cuts through present-tense anxiety and surfaces what Maya actually values about her career
- `decision_models/two_way_doors.md` — classifies each option's true reversibility, which determines how much process to apply and whether the RSU cliff is a real constraint or a framing artifact
- `mental_models/sunk_cost.md` — clears the "I've waited 18 months for this cliff" reasoning from the forward evaluation; the waiting is spent regardless of what she decides
- `mental_models/opportunity_cost.md` — maps what each path forecloses and identifies the real tradeoff structure beneath the nominal salary delta
- `frameworks/inversion.md` — builds the failure map for both paths, not just the startup; the large company path also has failure modes worth naming
- `critique_loops/blind_spot_analysis.md` — identifies what the prior five analyses are systematically missing; the categories of risk and consideration that the standard "career decision" framing tends to suppress

---

## Walkthrough

### Stage 1 — Regret Minimization

**Module:** `decision_models/regret_minimization.md`

**Why first:** The reason to start here and not with a salary analysis or an equity calculator is that regret minimization accesses a different evaluation function than present-tense analysis does. Maya is currently inside the decision — she can feel the $115K income drop, the anxiety about startup risk, the weight of the RSU cliff. The 80-year-old projection strips most of that salience away and surfaces what she actually values long-term. Running this first prevents the rest of the analysis from being a sophisticated rationalization of whatever the anxiety-driven default answer already is.

**Prompt (filled in):**

```text
You are applying the Regret Minimization Framework to the following decision.

Decision: Maya is a 31-year-old senior software engineer considering leaving a stable $245K job at a large tech company to join a 3-person AI startup as founding engineer. The offer is $130K base plus 1.5% equity. She has 18 months until her largest RSU cliff. She has 14 days to decide. The options are: (A) stay at the large company and vest the RSU cliff in 18 months, then reassess, or (B) join the startup now as employee #1.

Context: Maya is 31, no dependents, $90K in savings, a supportive partner who is slightly anxious about income. She is technically strong, respected by her team, and not miserable at her current job — but privately questions whether she is growing or just settling in. She finds the startup problem genuinely interesting and trusts her former colleague. Her main fears: the startup fails, she loses financial ground, her resume acquires a gap, and she has nothing to show for it.

Step 1 — Project forward to age 80.

Describe the version of Maya looking back at this moment in her career. She is older, settled, past the pressures and anxieties of her 31-year-old self. She has seen how this chapter of her life turned out.

Step 2 — Imagine Maya chose Option A: stay, vest the RSU cliff at month 18, then reassess.
What does her 80-year-old self think about this path?

Step 3 — Imagine Maya chose Option B: join the startup now.
What does her 80-year-old self think about this path?

Step 4 — Which choice produces more regret in the future-self frame?

Step 5 — What does this surface that present-tense analysis did not?

Step 6 — Flag any limitations of the regret frame here.
```

> **Future-self framing**
>
> The 80-year-old Maya is looking back at a career that is largely complete. The RSU cliff, the income gap, what her partner thought in 2026 — these are microscopic from this vantage. What she is evaluating is the shape of the chapter.
>
> **Option A — Stayed, waited for the cliff, reassessed:**
> The 80-year-old version of this path remembers the 18 months of waiting as a specific kind of uncomfortable clarity: she knew the offer was there, she knew she found the problem genuinely interesting, and she chose financial security and risk avoidance. The RSU cliff was real money. The decision was defensible. But there is something underneath: she waited for the cliff, and after it vested, she reassessed — and then found another reason to wait. This is not guaranteed to happen. But the regret in this path is not sharp; it is the dull, accumulated regret of inaction, the version where she wonders "what would have happened if I'd tried at 31, when I had the savings, no dependents, and someone I trusted asking me to co-build something." The cliff came and went. She stayed. The question did not go away.
>
> **Option B — Joined the startup:**
> Two branches. In the failure branch: the startup runs out of runway at month 16 and folds. The 80-year-old remembers this as one of the most formative professional periods of her life. She built something from zero. She made hard calls. She learned how companies actually work rather than watching from inside a large one. The startup failed, but the experience transferred — she is more capable, better networked, and has a different relationship to risk afterward. The failure, from age 80, does not register as a wound. It registers as data and experience. In the success branch, the regret calculus is even clearer. But notably, even the failure branch produces less regret than Option A.
>
> **Which choice produces more regret:** Option A — staying. The 80-year-old frame reveals that the primary driver of Maya's hesitation (the RSU cliff, the income drop) is a present-tense problem that her future self would find small relative to the cost of the path not explored.
>
> **What this surfaces that present-tense analysis didn't:**
> Present-tense analysis was anchored on financial risk. The regret frame surfaces a different, largely invisible consideration: Maya's relationship to her own professional identity. Her private uncertainty about whether she is growing or settling is not a minor texture — it is a load-bearing feature of how she will evaluate this chapter in retrospect. Present-tense framing suppressed it because it is harder to quantify than RSU values. The long-horizon frame makes it visible and treats it seriously.
>
> **Limitations of the regret frame here:** Moderate. The decision has significant financial consequences for a partner who is also affected — regret minimization frames the calculus around Maya's personal regret, which is incomplete. It also requires that Maya's self-knowledge at 31 is reliable enough to generate a trustworthy 80-year-old projection. One known gap: if Maya's values shift significantly over the next decade (e.g., she and her partner decide to have children, dramatically changing the financial calculus), the projection may be directionally correct but timing-wrong.

**What this tells Maya:** The long-horizon frame gives a directional signal: inaction is the higher-regret path. But it does not settle the question. The regret frame says "try it," but it doesn't yet say on what terms. That's what the next modules are for.

---

### Stage 2 — Two-Way Doors

**Module:** `decision_models/two_way_doors.md`

**Why now:** The regret minimization analysis pushed toward Option B. Before running five more modules on whether to take the offer, it is worth classifying what kind of decision this actually is — because the classification changes the stakes of getting it wrong. If joining the startup is a two-way door (reversible, bounded downside), the regret minimization signal is sufficient to act on. If it is a one-way door (irreversible, high switching cost), the full analytical load is justified. There is also a specific hypothesis worth testing: whether the RSU cliff changes the reversibility type of either option.

**Prompt (filled in):**

```text
You are a decision classification engine applying Jeff Bezos's two-way doors framework.

Decision to classify: Maya, a senior software engineer earning $245K, is deciding whether to (A) stay at her current employer for at least 18 more months to vest an RSU cliff, or (B) leave now to join a 3-person AI startup as founding engineer at $130K base plus 1.5% equity.

Context: Maya is 31, $90K savings, no dependents, supportive partner slightly anxious about income drop. The startup has $1.8M seed, ~14 months runway, no customers. Option A locks her in for 18 months psychologically even if not contractually, because leaving before the cliff feels like forfeiture. Option B requires immediate commitment.

Step 1 — Reversal cost analysis for both options.

Step 2 — Type markers for both options.

Step 3 — Overall classification for each option.

Step 4 — Recommended decision process.

Step 5 — Reversal conditions.
```

> **Option A — Stay and wait for the RSU cliff**
>
> Reversal cost analysis:
> - Financial: Low — she can leave at any time. The RSU cliff is "lost" if she leaves before 18 months, but this is an opportunity cost, not a literal cost. She doesn't lose money she has; she doesn't gain money she could have had.
> - Time: Medium — 18 months of professional life spent in a role that feels increasingly like maintenance. The time is the cost.
> - Relationship/reputation: Low — leaving a large company is normalized.
> - Identity: Low-to-medium — there is a creeping identity cost in the "waiting" narrative. Each month of waiting subtly reinforces a self-model of caution over action.
> - Lock-in risk: Medium and underrated. The RSU cliff creates a soft lock-in: the closer to 18 months she gets, the higher the perceived cost of leaving before it. This is the sunk cost trap disguised as forward planning.
>
> **Type classification: PARTIALLY REVERSIBLE — initially type-2, with friction increasing monthly as the cliff approaches.**
>
> Option A appears to be a safe, reversible default. It is not. The friction curve steepens every month — as the RSU cliff gets closer, "just wait a bit more" becomes increasingly compelling, and the 18-month wait turns into 18 months plus however long the next reason to wait takes. The one-way door for this option is not formal; it is psychological.
>
> **Option B — Join the startup**
>
> Reversal cost analysis:
> - Financial: High near-term. $115K income drop. Startup may fail and return her to the job market in 12–18 months with no severance and no RSU payout. $90K savings provides roughly 15 months of cushion at current spend.
> - Time: Medium. If the startup fails in 14 months, she is 32, senior experience intact, with founding engineer experience added. This is a strong re-entry position in a hot market for her skill set.
> - Relationship/reputation: Low. Founding engineer experience at an AI startup is not resume damage; it is resume differentiation, even if the company fails.
> - Identity: Low. Reversible. She can return to large-company employment.
> - Lock-in risk: Low-to-medium. If the startup succeeds, the equity becomes real and walking away from a growing company gets harder. This is the positive version of lock-in.
>
> **Type classification: TYPE-2 — reversible, bounded downside, fast feedback loop.**
>
> This is the non-obvious finding. Option B *feels* like a one-way door because of the income drop and visible risk. It is not. Given Maya's skill set, savings, and market position, the downside scenario (startup fails in 14 months) returns her to the job market at 32 with better credentials than she has today. The "reversal" is not only available but likely better than the status quo ante. The decision is more reversible than it looks.
>
> **Key implication:** Option A is more irreversible than it looks (soft lock-in via RSU cliff logic). Option B is more reversible than it looks (failure is recoverable and adds credentials). The conventional framing inverts both classifications.
>
> **Reversal conditions for Option B:**
> "Maya would reverse this decision (leave the startup) if: (a) the startup fails to sign its first paying customer by month 8, or (b) the founding team dynamic deteriorates meaningfully, or (c) a material family or personal circumstance changes the financial requirements." She would know to reassess within 12 months. The reversal process requires finding a new role (estimated 4–8 weeks in her market) at full senior engineer compensation.

**What this tells Maya:** The two-way doors analysis flips the conventional risk framing. The startup offer looks risky because of visible near-term costs (income, failure probability). But the reversibility analysis reveals that Option B has fast feedback and bounded downside, while Option A has a steepening lock-in curve that most people don't account for. The question is not "is the startup risky?" but "which option is actually harder to undo if it turns out to be wrong?"

---

### Stage 3 — Sunk Cost

**Module:** `mental_models/sunk_cost.md`

**Why now:** Every conversation Maya has had about this decision — with her partner, with friends, with herself at 2am — includes some version of "I've been waiting 18 months for this cliff." That sentence is sunk cost bias in a single phrase. The 18 months of waiting is gone regardless of what she decides. The cliff is forward-looking (money she would gain by staying), but the framing makes it feel like something already earned that would be wasted. Running the sunk cost module explicitly makes this visible before the opportunity cost analysis, so the forward evaluation is clean.

**Prompt (filled in):**

```text
You are a sunk cost analysis engine. Your job is to produce a clean forward-only evaluation by explicitly separating prior investment from marginal expected value.

Decision: Whether Maya stays at her current employer or joins the startup.

Current state: Maya has been at her current employer for 2+ years. She is 18 months from her largest RSU cliff. She has not yet formally declined the startup offer.

Forward options: (A) Stay and vest the RSU cliff in 18 months, then reassess. (B) Join the startup now. (C) Negotiate with the startup for a delayed start (2–3 months), then evaluate with more information.

Step 1 — Sunk cost inventory.

Step 2 — Set them aside.

Step 3 — Forward-only evaluation of each option.

Step 4 — Clean recommendation.

Step 5 — Sunk cost bias gap.
```

> **Step 1 — Sunk cost inventory**
>
> - Time invested at current employer: 2+ years. Not recoverable.
> - Career capital built at current employer (relationships, RSU schedule participation, tenure): partially sunk, partially transferable. The relationships and technical experience transfer; the RSU schedule does not.
> - 18 months of "waiting for the cliff": this is the key one. Maya has already spent this time waiting — she cannot un-spend it. The fact that she waited does not make the cliff more valuable; it makes the waiting cost sunk.
> - Psychological investment in the "I'm being responsible" narrative: sunk. Whether she stays or goes, the past 18 months were spent in that frame.
>
> **Step 2 — Setting aside**
>
> The time already spent waiting for the RSU cliff is irrecoverable regardless of what Maya decides now. Waiting longer does not "redeem" the 18 months she has already spent. The only forward question is: what does each option produce from today, evaluated as if the waiting had not happened?
>
> **Step 3 — Forward-only evaluation**
>
> *Option A — Stay and vest:*
> Forward cost: 18 months of professional time in a role that feels like maintenance. Forward value: the RSU cliff payout (call it $X), continued $245K compensation, and the option to reassess at month 18+. Probability the "reassess at month 18" plan produces a materially different decision landscape: moderate — the market, Maya's savings, and her appetite for risk will be similar; the same startup opportunity (or one like it) may not recur.
>
> *Option B — Join the startup now:*
> Forward cost: $115K/year income reduction for the period of startup employment. Risk of startup failure in ~14 months (partial or total). Forward value: 1.5% equity in a developer-tooling AI startup (value range: $0 to potentially significant); founding engineer experience; accelerated professional growth; working on a problem she finds genuinely interesting with someone she trusts.
>
> *Option C — Negotiate delayed start:*
> Forward cost: startup may not accommodate delay; the offer has a 14-day window. Low but real probability that pressing for a delay loses the offer. Forward value: a few more months of current compensation and more runway data on the startup.
>
> **Step 4 — Clean recommendation (forward-only):**
> On forward-only terms, the startup option (B or a negotiated variant) is competitive with Option A. The RSU cliff is real money, but when evaluated forward-only — not as accumulated waiting cost but as 18 more months of a role that feels like maintenance in exchange for a defined cash payout — the tradeoff is less lopsided than the sunk cost framing makes it appear. The forward-only case for Option A is "18 months of income premium + RSU payout." The forward-only case for Option B is "income reduction + equity exposure + professional acceleration."
>
> **Step 5 — Sunk cost bias gap:**
> Maya's default framing, contaminated by sunk cost, treats the cliff as something she is on the verge of earning — the natural endpoint of 2 years of investment. The clean evaluation treats it as a prospective 18-month commitment with a defined payout. The bias gap is significant: the RSU cliff feels much more like a sure thing being risked than the forward-only evaluation supports. This gap is not making her stay — but it is making the "stay" option feel more compelling than it actually is on forward terms.

**What this tells Maya:** The sunk cost module does not tell her to leave. It tells her to stop counting the 18 months she has already waited as a reason to keep waiting. Once the waiting time is set aside, the stay vs. go tradeoff looks different — less like "protecting something she has earned" and more like "choosing to spend 18 months on one thing versus another."

---

### Stage 4 — Opportunity Cost

**Module:** `mental_models/opportunity_cost.md`

**Why now:** With the sunk cost cleared, the opportunity cost analysis can run clean. What does staying actually foreclose? What does joining actually foreclose? The nominal analysis (stay: keep $245K, risk RSU; join: take $130K, gain equity) misses most of what is actually being traded. Opportunity cost forces the full accounting.

**Prompt (filled in):**

```text
You are an opportunity cost analyst. Your role is not to evaluate whether joining the startup is good in absolute terms — it is to evaluate what each option forecloses compared to its alternatives.

Decision under consideration: Maya joining the AI startup vs. staying at her current employer.
Resource being committed: Maya's professional time, energy, and skill for the next 18–36 months — the window that matters most for her career trajectory.
Context: Maya is a 31-year-old senior software engineer with strong technical skills, high market value, and an offer to be employee #1 at an AI startup with seed funding and a trusted founder. She has 14 days to decide.

Step 1 — Enumerate what staying forecloses (alternatives not available if she stays).

Step 2 — Enumerate what joining forecloses (alternatives not available if she joins).

Step 3 — Identify the highest-value thing foreclosed by each option.

Step 4 — Revised judgment: which foreclosure is harder to recover from?
```

> **Step 1 — What staying forecloses:**
>
> 1. This specific offer, with this specific founder, at this specific point in the company's formation. First employee terms (1.5% equity, founding engineer identity, ground-floor culture) do not recur. If the company reaches 50 employees and she joins then, the same salary buys 0.1–0.15% equity and a senior IC role, not a founding role.
> 2. The learning compression that comes from building a company from nothing. At a large company, Maya optimizes within a defined system. At a 4-person startup, she builds the system. These are not the same skill development path, and the large company path does not develop the startup skills over time — it develops large-company skills.
> 3. The window of low personal obligations. Maya is 31, no kids, $90K saved, supportive partner. This is one of the highest-optionality windows in a professional's life for taking income risk. At 36, with a mortgage and a child, the same calculation looks meaningfully different.
> 4. The relationship capital with this founding team at this moment. Trust-based founding team relationships built at the beginning of a company are not re-enterable later.
>
> **Step 2 — What joining forecloses:**
>
> 1. The RSU cliff payout in 18 months. This is real money; call it $60–80K after tax (estimate based on typical cliff structures). It does not vest if she leaves now.
> 2. The current compensation level ($245K) for the duration of startup employment. The income gap is real and must be absorbed by savings.
> 3. Predictability. The 45–50 hour workweek and stable team relationships are foreclosed. The startup is projecting 60–70 hours.
> 4. The optionality of reassessing in 18 months with more information (about the startup's progress, about the market, about her own preferences).
>
> **Step 3 — Highest-value foreclosure by each option:**
>
> Staying forecloses: this specific founding opportunity on these terms. The founder-stage equity grant, the founding engineer identity, and the building-from-scratch learning compression are not recoverable later in the company's life. They are also not available at other companies in the same form — each founding opportunity is unique.
>
> Joining forecloses: the RSU cliff payout and the next 18 months of current salary. These are real and quantifiable. The cliff payout is a one-time event; the salary gap is a temporary condition (startup engineers who stay or return to large companies recover compensation within 12–18 months of re-entry).
>
> **Step 4 — Which foreclosure is harder to recover from:**
>
> Joining forecloses things that are financially recoverable: the RSU cliff payout is a one-time sum that Maya's career will produce equivalents of in other forms; the salary gap is temporary; the predictability can be restored by leaving the startup if needed.
>
> Staying forecloses something that is structurally non-recoverable: this exact opportunity at this stage of this company. This is not a "there will be other startups" dismissal — there may be others, but they will be different companies, different teams, and different equity terms. The founding-engineer opportunity with someone she trusts is not a category of recurring event; it is a singular offer.
>
> The opportunity cost analysis favors joining. What staying forecloses is harder to recover than what joining forecloses.

**What this tells Maya:** The opportunity cost analysis clarifies the structure of the real trade. The financial costs of joining (RSU cliff, income gap) are real but recoverable. What staying forecloses — this specific founding opportunity on these terms — is structurally non-recoverable. This doesn't mean she should definitely join; it means the cost of staying is larger than the nominal "income stability" framing suggests.

---

### Stage 5 — Inversion

**Module:** `frameworks/inversion.md`

**Why now:** Four modules in, the analysis is converging on a directional case for joining. This is the right moment to invert — not to validate the case against joining (the regret analysis covered that), but to build the failure map for both paths equally. The inversion is only useful here if it treats staying as a plan that can fail, not just joining. Most people only invert the risky option. Both deserve it.

**Prompt (filled in):**

```text
You are an inversion reasoning engine.

Desired outcome: Maya makes a decision she is satisfied with at the 3-year mark — meaning: she either thrived at the startup and is glad she went, or she stayed and used the 18 months to position herself for something better, not just to cash the cliff.

Desired outcome is NOT: simply maximizing short-term compensation or avoiding startup failure.

Step 1 — What would guarantee the "join the startup" path fails badly? Be comprehensive and specific. Aim for at least 8 failure modes.

Step 2 — What would guarantee the "stay and wait" path fails badly? At least 5 failure modes for this one too.

Step 3 — Rate each by likelihood and severity.

Step 4 — Top 3 failure modes across both paths.

Step 5 — Summary.
```

> **Failure modes for joining the startup:**
>
> 1. **The startup runs out of runway before product-market fit.** $1.8M seed, 14 months runway, no customers. If the runway expires without revenue and no follow-on funding, the company folds. Likelihood: MEDIUM. Severity: HIGH (not fatal to Maya's career, but painful and disruptive).
>
> 2. **Maya discovers she and the founder have misaligned work styles at 4 people that didn't show at the colleague level.** Small team dynamics expose incompatibilities that large-org collegial relationships don't. Likelihood: LOW-MEDIUM. Severity: HIGH.
>
> 3. **The equity is worth nothing because the cap table has structure that subordinates her 1.5%.** If the seed was raised with onerous liquidation preferences or a low valuation cap, the founder's 1.5% may pay out at zero in most exit scenarios. Maya may not know this until she reads the documents. Likelihood: MEDIUM (common in early-stage cap table structures). Severity: HIGH on the financial case for joining.
>
> 4. **The 60–70 hour work expectation degrades Maya's relationship and health in ways that have long-tail costs.** Partner anxiety about income becomes partner resentment about absence. Likelihood: LOW if managed, MEDIUM if not discussed explicitly before accepting. Severity: HIGH.
>
> 5. **The developer-tooling market becomes crowded and the product loses differentiation before launch.** AI developer tools are a competitive landscape; a 14-month runway with no customers means the product is pre-validation. Likelihood: MEDIUM. Severity: MEDIUM-HIGH (reduces equity value without ending the experience).
>
> 6. **Maya is a great senior engineer but has never built from nothing; the founding engineer role exposes a skills gap she didn't know she had.** Building infrastructure from zero, making architecture decisions without oversight, and wearing non-engineering hats is different from operating in a mature engineering org. Likelihood: LOW (she is technically strong). Severity: MEDIUM.
>
> **Failure modes for staying:**
>
> 1. **The RSU cliff vests and Maya stays anyway — the "I'll reassess at 18 months" plan produces no decision, just a new reason to wait.** This is the highest-likelihood failure mode for Option A. Likelihood: HIGH. Severity: HIGH (not dramatic, but the quiet accumulation of professional stasis).
>
> 2. **The startup either succeeds significantly or is acquired in 18 months, and Maya watches colleagues she trusted build something she could have been part of.** Likelihood: LOW-MEDIUM. Severity: HIGH on regret.
>
> 3. **Maya's current employer has a reorg, layoff, or team dissolution in the next 18 months that eliminates the stability she stayed for.** Large tech companies are not immune to restructuring. Likelihood: MEDIUM (given the current macro environment). Severity: MEDIUM-HIGH (the stability premium she paid is gone and the startup offer is gone too).
>
> 4. **The partner's anxiety about income doesn't resolve at the cliff vesting — it shifts to a new concern, and the stay decision didn't actually fix the underlying dynamic.** Likelihood: LOW if the decision is made collaboratively, MEDIUM if the partner anxiety is being managed around rather than addressed. Severity: MEDIUM.
>
> **Top 3 failure modes across both paths:**
>
> **#1 — Option A failure: she vests, stays, and uses the cliff as a new reason to delay the decision rather than as the trigger for a genuine reassessment.** This is the highest-likelihood failure across both paths. Avoidance: define now, before the cliff, what specific conditions would make her leave at month 18 — and write them down.
>
> **#2 — Option B failure: the equity is structurally impaired by cap table terms she hasn't reviewed.** This is correctable before deciding. Avoidance: have an attorney review the offer documents, specifically the cap table, liquidation preferences, and any existing SAFEs or notes that would dilute her 1.5% in a non-unicorn exit.
>
> **#3 — Option B failure: the runway expires without funding and she's back on the market in 14 months.** Avoidance: negotiate explicitly for what happens to her equity and role if the company needs to extend runway (down-round, bridge, shutdown). Understand the downside scenario contractually before joining.
>
> **Summary:** To succeed on either path, Maya needs to avoid the passive drift failure mode on Option A (stay, vest, drift) and the fine-print failure mode on Option B (join without reviewing cap table mechanics). The startup has real failure risks, but most of them are professionally recoverable. The stay path's most dangerous failure mode is also its least visible: the quiet narrowing of options that comes with sustained inaction.

**What this tells Maya:** The inversion's most important output is the symmetry of failure modes. The startup has visible failure modes (runway, market, equity structure) that are mostly recoverable or checkable. The stay path has a less visible but high-probability failure mode: the cliff vests and becomes the next reason to wait, not the trigger for a genuine decision. Naming that mechanism explicitly changes how Maya should approach Option A if she chooses it.

---

### Stage 6 — Blind Spot Analysis

**Module:** `critique_loops/blind_spot_analysis.md`

**Why last:** Five modules in, the analysis has produced a coherent directional case. The blind spot analysis runs last specifically because this is when invisible gaps are most dangerous — the analysis feels complete, which means anything missing is also invisible. The job here is not to reopen the prior conclusions but to check what categories of consideration the analysis has systematically omitted.

**Prompt (filled in):**

```text
You are a blind spot analyst. Your job is not to evaluate the quality of this analysis — it is to find what is structurally absent from it.

Analysis to evaluate: Maya has run regret minimization (directional case for joining), two-way doors (startup is more reversible than it looks; stay path has soft lock-in), sunk cost (clear the RSU cliff framing), opportunity cost (joining forecloses less-recoverable things), and inversion (both paths have failure modes; most startup failures are recoverable; stay path's failure mode is drift). The overall thrust: the analysis favors joining, with the key condition of reviewing cap table mechanics and negotiating explicit runway/failure terms before signing.

Domain/context: personal career decision for a 31-year-old senior software engineer.

Audit for blind spots across: perspective gaps, timeframe gaps, domain expertise gaps, assumption gaps, and incentive/power gaps.
```

> **1. Perspective gaps**
>
> The analysis is entirely from Maya's perspective. Two perspectives are absent:
>
> The partner's perspective has been treated as a constraint (anxious about income) rather than a stakeholder with independent considerations. A decision that produces significant relationship strain has costs that are not in any of the prior five modules. The analysis has modeled around the partner anxiety rather than investigating it.
>
> The founder's perspective is absent. Maya has evaluated the offer but hasn't yet asked the founder questions that would change her evaluation: Why is she the specific person they want? What does "founding engineer" actually mean in terms of decision authority, not just title? What happens to her equity if the company raises a Series A at a significantly higher dilution than expected? How does the founder define success for the company, and is that definition aligned with what Maya would find professionally meaningful?
>
> **2. Timeframe gaps**
>
> The analysis has focused on the 18-month and 3-year horizons. What is missing:
>
> Short horizon: what happens in the 14 days before the deadline? Maya has not negotiated. The offer was presented; she has not tested whether the terms are movable. The 14-day window is presented as a binary accept/decline, but it is also a negotiation window.
>
> Long horizon (10+ years): if the startup succeeds modestly — acquired for $15M in 4 years — what does 1.5% after dilution, preferences, and taxes actually produce? The equity scenario math has not been run at even rough order of magnitude, and "equity" is doing significant work in the pro-join case without any quantification.
>
> **3. Domain expertise gaps**
>
> Legal: the analysis identified that cap table review is needed but has not specified what the specific terms to look for are. Standard startup offer documents contain vesting acceleration clauses, anti-dilution provisions, and right-of-first-refusal terms that materially affect the practical value of the equity.
>
> Developer-tooling market: the analysis treats this as a favorable market environment without examining what the specific competitive dynamics are. Who are the direct competitors? What is the product's current state? "No paying customers" at month X of a developer-tooling product is a different signal depending on what "month X" means — is this pre-launch or post-launch with poor traction?
>
> **4. Assumption gaps**
>
> The analysis assumes Maya's skills are directly transferable to a founding engineer role. This may be true, but it has not been tested. Founding engineers who previously worked only in large engineering orgs sometimes find the transition harder than anticipated — not because they lack skill, but because large-org engineering and startup engineering are different disciplines.
>
> The analysis treats the income drop as recoverable because Maya can return to large-company employment at full compensation. This assumes the senior engineering market remains strong. In a significant market downturn, that assumption weakens.
>
> **5. Incentive and power gaps**
>
> The founder's incentives are not fully examined. The founder benefits from having Maya join — a high-quality first employee substantially increases the startup's probability of success and its ability to raise a next round. The founder's enthusiasm for this offer is not independent signal; it is partially explained by his strong incentive for her to say yes. Has Maya stress-tested the terms against what she might get from a different early-stage company, or benchmarked the equity against market rates for employee #1?
>
> The analysis has not examined what Maya's current employer would do if they knew she was considering leaving. She has not tested whether her current role or compensation is negotiable. A meaningful raise, a more interesting project assignment, or a different internal role might change the option structure in ways the binary stay/join framing doesn't capture.

**What this tells Maya:** The blind spot analysis surfaces two immediately actionable findings. First, she hasn't negotiated — the offer terms are not fixed, and 14 days is a negotiation window, not just a decision window. Second, the partner conversation has been managed around rather than had. The partner's perspective is not just a constraint on the decision; it's a factor that should be investigated as a co-decision rather than a variable to route around. The equity math also needs to be run, even roughly, before "equity upside" can do the work it is doing in the pro-join case.

---

## Synthesis

Six modules on this decision do not produce "join" or "stay." They produce a set of conditions under which the decision becomes honest.

The directional signal from the analysis is consistent: the startup path is more reversible than it appears, the stay path has a higher-probability failure mode (drift) than most people applying conventional risk framing would assign, and the opportunity cost of staying forecloses things that cannot be recovered on the same terms. The regret minimization analysis produced the clearest signal: the 80-year-old Maya is less likely to regret a failed startup attempt than a missed founding-stage opportunity.

But the blind spot analysis identified something the other five modules missed: **this is not yet a binary decision because the offer has not been negotiated.**

The non-obvious move is to recognize that "join or decline" is a frame Maya accepted from the initial offer, not a genuine constraint. The offer can be restructured in ways that change the type classification of the decision itself. Specifically:

**The recommended path is not "join" or "stay." It is: negotiate terms that make the startup offer into a structurally different deal, then decide.**

The terms worth negotiating, in priority order:

1. **Equity acceleration on a defined trigger.** Maya's 1.5% vests over the standard four-year schedule. She should negotiate for a 12-month cliff with accelerated vesting if she is terminated without cause (single-trigger acceleration) and full acceleration on acquisition (double-trigger). Without these, the equity value is controlled by events outside her control in ways that are especially risky at a company with 14 months of runway.

2. **A path to market-rate compensation at month 9 or month 12 contingent on a funding milestone.** The $130K base should not be a permanent condition — it should be tied to a Series A or equivalent milestone with an explicit agreement to revisit to $200K+ at that point. This is a standard ask from a quality founding engineer and a reasonable concession for a well-run startup to make.

3. **A defined "mutual exit" protocol.** What does "this isn't working" look like from both sides, and how does separation happen? The inversion module identified relationship and work-style incompatibility as a real failure mode. Negotiating an explicit 90-day mutual evaluation period — where either party can separate with defined equity treatment for the earned tranche — is not pessimism; it is professional hygiene that most founding teams should have and don't.

4. **Cap table review by her own attorney.** Non-negotiable before signing. The inversion module flagged this; the blind spot analysis confirmed it. The equity is doing significant work in the forward case. If the existing SAFE/note structures mean 1.5% pays out only in top-decile exit scenarios, the forward case for joining changes materially.

If the founder agrees to these terms — or to a reasonable subset of them — the offer becomes a structurally different deal. The income reduction is still real, but the equity risk, the runway risk, and the exit risk are all better bounded. More importantly, a founder who responds well to these asks (rather than interpreting them as distrust) is providing direct evidence of the kind of collaborator he is at the founding stage, which is more valuable information than any equity calculation.

The partner conversation comes before any of this. The prior analysis has treated partner anxiety as background context. It is not. A 14-day deadline is also a "talk to your partner with real numbers and real scenarios for two hours" deadline. Maya should run the inversion module's failure scenarios — particularly the 60–70 hour week dynamic — as a direct conversation with her partner before negotiating or deciding. The relationship costs of this decision are not in the equity spreadsheet, and they are not recoverable on the same timeline as professional costs.

**The actual recommendation:** Negotiate the terms above within the 14-day window. Have the real partner conversation. Have an attorney review the cap table. If the terms move in the directions above, and the partner conversation produces alignment rather than suppressed anxiety — take the offer.

If the founder won't negotiate on any of these dimensions, that is also information worth having before signing.

---

## Key Takeaways

- **Personal decisions require long-horizon frames that present-tense analysis systematically suppresses.** The regret minimization module isn't a feel-good exercise — it surfaces a different evaluation function. Present-tense analysis loads decisions with financial anxiety, social comparison, and loss aversion. The 80-year-old frame strips most of that away and accesses what actually matters to the decision-maker. Running it first prevents the rest of the analysis from rationalizing the anxiety-driven default.

- **For personal decisions, reversibility is almost always more complex than it looks in both directions.** The two-way doors module produced the key insight: the "safe" option (stay) is less reversible than it appears because of psychological soft lock-in, while the "risky" option (join) is more reversible than it appears because failure is recoverable and credential-additive. Conventional risk framing in personal decisions reliably inverts this. Always run the reversibility analysis before assuming you know which path is the one-way door.

- **Sunk cost shows up in personal decisions with a specific disguise: waiting.** In business decisions, sunk cost looks like defending a failed project. In personal decisions, it looks like "I've waited this long, it would be a waste to leave before the cliff." The mechanism is identical, but the surface form is different enough that people don't recognize it as sunk cost reasoning. Naming the prior investment explicitly and then setting it aside is the work — and it is work, not a formality.

- **The blind spot analysis is most valuable precisely when the analysis feels complete.** After five modules, the directional case was converging. The blind spot analysis found the two most actionable things in the entire session: the partner conversation was being managed around rather than had, and the offer hadn't been negotiated. Both of these are immediately actionable and would not have appeared in any of the prior modules, because prior modules were evaluating the decision as presented, not the decision as it could be restructured.

- **Personal decisions often have a hidden third option: renegotiate the terms.** Binary framing (join or stay) is usually a frame the decision-maker accepted from the initial offer, not an actual constraint. The synthesis found that negotiating equity acceleration, a compensation revision trigger, and a mutual exit protocol changes the type-1/type-2 character of the decision itself. This option — restructure the offer before deciding — is invisible in most personal decision analyses and is frequently the right move for high-stakes, partially-reversible decisions.

- **Applying MindForge to personal decisions requires treating the decision-maker as a stakeholder with values, not just a rational actor with preferences.** The opportunity cost and sunk cost modules work similarly across business and personal decisions. The regret minimization module is distinct: it forces the analysis to take the decision-maker's identity and long-term self-model seriously as decision inputs, not as soft background. A career decision that is "correct" by financial calculation but wrong for who Maya is trying to become is not actually the right decision. The modules together create space for that consideration to appear — which spreadsheets and standard cost-benefit analyses do not.

---

## Adapt This Example

This walkthrough is built for a specific type of personal decision: a career inflection point with competing financial and identity considerations, a defined deadline, and a trusted relationship at the center. The module sequence and the synthesis logic adapt to other high-stakes personal decisions, but the modules to emphasize change depending on what type of decision it is.

**Career change (different field, not just different company):** Keep regret minimization and sunk cost as anchors — identity investment in a current career is one of the most powerful sunk cost traps in personal decisions. Add `decision_models/opportunity_assessment.md` to evaluate the new field's actual asymmetry and timing window. Replace `frameworks/inversion.md` with `critique_loops/assumption_testing.md` if the new field is unfamiliar — you need to surface assumptions before you can invert them.

**Relocation (personal or partner-driven):** The key module is `mental_models/opportunity_cost.md` applied symmetrically — enumerate what each location forecloses for both people, not just the person driving the decision. Add `frameworks/second_order_effects.md` to map downstream effects on community, career, and relationship. Regret minimization is useful but requires running it from both partners' perspectives independently before comparing.

**Having children:** `decision_models/two_way_doors.md` is technically useful here but must be applied carefully — this is the most one-way-door personal decision that exists, and the module's framework produces its most sobering output in this context. Regret minimization is the central module, with an important caveat from the framework itself: the projection requires enough self-knowledge to generate a reliable future-self image. `critique_loops/blind_spot_analysis.md` is especially valuable here because of the perspective gap it surfaces — the child's interests are not representable in any of the prior modules, which is a genuine structural absence.

**Leaving a relationship:** `mental_models/sunk_cost.md` is the critical starting module — relationship duration is one of the most powerful sunk cost amplifiers in personal decisions. Follow with `frameworks/inversion.md` applied to both staying and leaving (not just leaving). The blind spot analysis should be run specifically on the "staying" case, because motivated reasoning in relationship decisions typically runs toward staying, not leaving.

**Returning to school:** Regret minimization and opportunity cost are the two central modules. Opportunity cost analysis should be run with extreme specificity: what is the resource being committed (2 years, tuition, income forgone), what are the real alternatives, and is the degree the actual purchase or is the network, credential, or forced-focus the actual purchase? These often have different answers, and conflating them produces poor decisions in both directions.

**Swap `critique_loops/blind_spot_analysis.md` for `critique_loops/adversarial_review.md`** when the decision involves another person who has strong incentives for you to decide a particular way — a founder who wants you to join, a recruiter who wants you to take the offer, a partner who wants to relocate. Adversarial review pressure-tests whether the analysis has been unconsciously shaped by the incentives of the most motivated party.

The module sequence in this example is a reasoning architecture, not a checklist. Use it to pressure the decision into honesty — not to replace judgment, but to make sure the judgment you're exercising is actually yours.
