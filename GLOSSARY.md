# Glossary

Terms used across MindForge modules. Definitions are precise but not exhaustive — follow links to modules for fuller treatment.

---

## A

### Adversary / Adversarial Review
A critique stance in which the reviewer actively tries to defeat an argument, expose its weakest points, or find failure modes — as opposed to a friendly review that assumes good faith and fills gaps charitably. Adversarial review is not about being hostile; it is about stress-testing ideas under the assumption that reality will be at least as harsh as the adversary.

*Example:* Before launching a pricing change, an adversarial reviewer asks "How does this play out if competitors immediately match us?" rather than "How does this play out if everything goes to plan?"

*Used in:* [`critique_loops/devils_advocate.md`](critique_loops/devils_advocate.md), [`analysis_modes/red_team_mode.md`](analysis_modes/red_team_mode.md)

---

### Antithesis
The direct counter-position to a thesis in a dialectical argument. The antithesis is not merely a negation; it identifies what the thesis gets wrong or overlooks, setting up productive tension that a synthesis must resolve.

*Example:* Thesis: "Speed is the primary competitive advantage." Antithesis: "Speed without reliability destroys trust faster than slowness does."

*Used in:* [`frameworks/dialectical_thinking.md`](frameworks/dialectical_thinking.md)

---

### Assumption (Explicit / Implicit / Meta)
A belief treated as true without direct verification. **Explicit assumptions** are stated openly. **Implicit assumptions** are unstated beliefs embedded in framing or reasoning. **Meta-assumptions** are assumptions about the process of reasoning itself (e.g., "this situation is analogous to past cases"). Surfacing implicit and meta assumptions is often where the highest-leverage critique lives.

*Example:* A market-entry plan explicitly assumes 10% market share in Year 1. Implicitly, it assumes the incumbent won't respond. The meta-assumption is that historical growth rates in adjacent markets apply here.

*Used in:* [`critique_loops/assumption_testing.md`](critique_loops/assumption_testing.md)

---

### Asymmetry
A favorable ratio of potential upside to potential downside in a decision or bet. An asymmetric opportunity is one where being right produces outsized gains and being wrong produces limited, manageable losses. Asymmetry is distinct from probability — a low-probability outcome can still be worth pursuing if the payoff structure is sufficiently asymmetric.

*Example:* Spending two hours writing a speculative pitch costs little if rejected but could unlock a major partnership if accepted — asymmetric effort-to-reward ratio.

*Used in:* [`decision_models/opportunity_assessment.md`](decision_models/opportunity_assessment.md)

---

### Asymmetric Bet
A specific decision where the cost of attempting is bounded and recoverable, while the reward of succeeding is large and difficult to replicate. Asymmetric bets are actively sought by investors and strategists because expected value calculations favor them even at low win rates.

*Example:* Purchasing a small equity stake in an early-stage company: maximum loss is the investment; potential gain is multiples of capital.

*Used in:* [`decision_models/opportunity_assessment.md`](decision_models/opportunity_assessment.md), [`analysis_modes/investor_mode.md`](analysis_modes/investor_mode.md)

---

## B

### Base Rate
The naturally occurring frequency of an outcome in a relevant reference class, prior to considering the specific details of a particular case. Ignoring base rates in favor of vivid case-specific details is the core error of base rate neglect. Always ask: "In situations like this, how often does X actually happen?"

*Example:* The base rate for new restaurant survival past year two is roughly 40–50%. A restaurateur who ignores this because their concept "feels different" is committing base rate neglect.

*Used in:* [`mental_models/base_rate_neglect.md`](mental_models/base_rate_neglect.md)

---

### Bayesian Updating
The practice of revising a probability estimate (posterior) when new evidence arrives, by multiplying the prior probability by the likelihood ratio of the new evidence. In plain terms: start with a prior belief, observe evidence, update the belief in proportion to how strongly the evidence distinguishes between hypotheses.

*Example:* You estimate a 30% chance a project will be delayed. A key supplier then misses a milestone. Bayesian updating means revising your estimate upward — say, to 55% — rather than dismissing the signal or overreacting by going straight to 90%.

*Used in:* [`frameworks/probabilistic_reasoning.md`](frameworks/probabilistic_reasoning.md)

---

### Binding Constraint
The single constraint that, if relaxed, would most improve overall system performance. In any constrained system, one bottleneck limits throughput; relieving non-binding constraints produces no gain until the binding one is addressed. Identifying the binding constraint is prerequisite to effective intervention.

*Example:* A software team's deployment pipeline is slow because tests take 45 minutes. Hiring more engineers (not the binding constraint) will not speed up releases; only optimizing the test suite will.

*Used in:* [`problem_decomposition/constraint_mapping.md`](problem_decomposition/constraint_mapping.md)

---

### Blind Spot
A category of risk, consideration, or stakeholder systematically excluded from analysis — not because it was evaluated and dismissed, but because the analyst's frame never pointed toward it. Blind spots differ from known unknowns; they are unknown unknowns made visible only by deliberate structured search.

*Example:* A product team analyzing churn focuses on feature gaps but has a blind spot around customer support quality, which turns out to be the dominant driver.

*Used in:* [`critique_loops/blind_spot_analysis.md`](critique_loops/blind_spot_analysis.md)

---

### Bottleneck
The step or resource in a process that constrains total throughput. Work piles up before a bottleneck and starves downstream of it. Distinct from a binding constraint in that a bottleneck is always process-specific; a binding constraint may apply to strategic decisions as well.

*Example:* In a content pipeline, editing capacity is the bottleneck: writers produce faster than editors can review, so finished-content output is capped by editor hours regardless of writing speed.

*Used in:* [`problem_decomposition/constraint_mapping.md`](problem_decomposition/constraint_mapping.md)

---

## C

### Calibration
The degree to which stated confidence levels match observed frequencies of being correct. A well-calibrated reasoner who says "I'm 80% confident" is right approximately 80% of the time across many such statements. Poor calibration manifests as overconfidence (claiming high certainty on beliefs that are often wrong) or underconfidence.

*Example:* If you say "I'm 90% sure this will ship on time" but projects you rate 90% confident ship on time only 55% of the time, your confidence is poorly calibrated upward.

*Used in:* [`frameworks/probabilistic_reasoning.md`](frameworks/probabilistic_reasoning.md)

---

### Causal Tree / Fishbone
A structured diagram that decomposes a problem or outcome into its contributing causes, displayed as a hierarchy (tree) or branching spine (fishbone/Ishikawa). Each branch represents a causal category; sub-branches show contributing factors. The goal is to distinguish proximate from root causes systematically.

*Example:* A fishbone diagram for "late product launches" might have branches for Process, People, Technology, and Suppliers — with "unclear requirements" appearing under Process as a recurring sub-cause.

*Used in:* [`problem_decomposition/root_cause_analysis.md`](problem_decomposition/root_cause_analysis.md)

---

### Chesterton's Fence
The principle that you should not remove or change something until you understand why it was put there. The name comes from G.K. Chesterton's parable: a reformer who sees a fence in the middle of a road and wants to remove it should first find out why it was built. Understanding the original purpose often reveals that the "obvious" change would cause harm.

*Example:* A new engineer removes a seemingly redundant database index "for cleanliness." The index was there to prevent a timeout on a quarterly reporting query that runs every 90 days — a fact discovered only after the next reporting cycle fails.

*Used in:* [`mental_models/chesterton_fence.md`](mental_models/chesterton_fence.md)

---

### Compounding Advantage
A competitive position where each increment of progress makes the next increment easier or faster — creating a self-reinforcing edge that widens over time. Unlike static advantages, compounding advantages grow without proportional additional investment. Network effects and learning curves are canonical examples.

*Example:* A platform with more buyers attracts more sellers, which attracts more buyers — each transaction reinforces the advantage, making it harder for a new entrant to compete even with equivalent initial resources.

*Used in:* [`analysis_modes/strategist_mode.md`](analysis_modes/strategist_mode.md)

---

### Confidence Level
A qualitative or quantitative marker on a claim indicating the analyst's assessed probability that the claim is accurate. MindForge outputs use three tiers: **HIGH** (strong evidence, low uncertainty), **MEDIUM** (partial evidence or meaningful uncertainty), **LOW** (limited evidence or high uncertainty). Confidence levels should be calibrated — stated confidence should match actual accuracy rates over many predictions.

*Example:* "The market is growing — CONFIDENCE: MEDIUM" signals a directional belief with noted uncertainty, prompting the reader to seek additional evidence before betting heavily on it.

*Used in:* [`frameworks/probabilistic_reasoning.md`](frameworks/probabilistic_reasoning.md)

---

### Constraint (Hard / Soft / Assumed)
A limitation on the solution space of a problem. **Hard constraints** are non-negotiable (legal requirements, physical limits). **Soft constraints** are preferences or defaults that can be overridden with sufficient justification. **Assumed constraints** are restrictions treated as fixed that are actually negotiable — often the richest source of breakthrough solutions.

*Example:* "We must launch in Q3" may be a hard constraint (contract deadline) or an assumed constraint (internal pressure that could be renegotiated). Distinguishing them changes the entire solution space.

*Used in:* [`problem_decomposition/constraint_mapping.md`](problem_decomposition/constraint_mapping.md)

---

### Contrarian
An analyst who deliberately takes positions opposite to consensus, not for novelty's sake but to surface the conditions under which the consensus view breaks down. A contrarian argument is only valuable if it is grounded — it must identify what the majority is missing, not simply disagree.

*Example:* When the consensus view is "remote work will dominate permanently," a grounded contrarian asks: "Which industries, roles, and company cultures will structurally revert — and why?"

*Used in:* [`analysis_modes/contrarian_mode.md`](analysis_modes/contrarian_mode.md)

---

### Counterfactual
A conditional statement about what would have happened under different circumstances — specifically, if a cause had been absent or different. Counterfactual reasoning is essential for evaluating causality and attributing credit or blame accurately.

*Example:* "The campaign drove 500 new signups" is a claim about impact. The counterfactual question is: "How many signups would we have gotten without the campaign?" If the answer is 480, the true campaign effect is only 20.

*Used in:* [`analysis_modes/red_team_mode.md`](analysis_modes/red_team_mode.md), [`problem_decomposition/root_cause_analysis.md`](problem_decomposition/root_cause_analysis.md)

---

## D

### Devil's Advocate
A structured role in which someone argues against a proposal not necessarily because they believe the opposing position, but to stress-test the proposal's weaknesses. The devil's advocate differs from a contrarian in that the role is explicitly temporary and assigned — its purpose is critique, not genuine dissent.

*Example:* In a product review, a devil's advocate might argue "What if our fastest-growing user segment is also the least monetizable?" regardless of their personal view, to force the team to address the risk.

*Used in:* [`critique_loops/devils_advocate.md`](critique_loops/devils_advocate.md)

---

### Dialectic
A method of reasoning through the structured opposition of a thesis and antithesis to arrive at a synthesis that integrates or transcends both. Dialectical thinking treats contradiction as productive rather than as a sign of error — the tension between opposing positions is the engine of refinement.

*Example:* Thesis: "Optimize for speed." Antithesis: "Optimize for quality." Synthesis: "Identify which decisions require irreversible quality investments and which can be shipped fast and iterated."

*Used in:* [`frameworks/dialectical_thinking.md`](frameworks/dialectical_thinking.md)

---

## F

### Feedback Loop (Reinforcing / Balancing)
A causal structure in which the output of a system feeds back as input, either amplifying change (reinforcing loop) or damping it toward equilibrium (balancing loop). Reinforcing loops drive exponential growth or collapse; balancing loops drive stability. Most real systems contain both types in tension.

*Example:* A reinforcing loop: more users → more content → better recommendations → more users. A balancing loop in the same system: more users → more moderation load → slower response → reduced satisfaction → slower user growth.

*Used in:* [`frameworks/systems_thinking.md`](frameworks/systems_thinking.md)

---

### First Principles
Reasoning from foundational truths — the smallest set of claims that cannot be further decomposed and that are independently verifiable — rather than from analogy, convention, or inherited assumptions. First-principles thinking asks: "What do we know with certainty, and what can we build from there?"

*Example:* Instead of pricing a product by benchmarking competitors, a first-principles approach asks: "What is the actual cost to produce this? What value does it create for the customer? What price follows from those facts?"

*Used in:* [`frameworks/first_principles.md`](frameworks/first_principles.md)

---

## H

### Hallucination
A confident-sounding claim generated without grounding in evidence or verifiable fact — particularly a specific claim (a statistic, a citation, a proper noun) that cannot be confirmed and may be fabricated. In analytical contexts, hallucination risk is highest for precise quantitative claims, historical details, and source attributions.

*Example:* An analysis cites "a McKinsey 2022 study showing 73% of enterprises adopted X" but no such study exists. The specific number and source are hallucinated.

*Used in:* [`critique_loops/hallucination_detection.md`](critique_loops/hallucination_detection.md)

---

### Hanlon's Razor
The heuristic: "Never attribute to malice what can be adequately explained by incompetence (or negligence or ignorance)." Hanlon's Razor reduces the frequency of adversarial misinterpretation by defaulting to benign explanations when evidence is ambiguous, preserving analytical resources for cases where malice is actually evidenced.

*Example:* A vendor misses a deliverable. Hanlon's Razor suggests investigating whether they were confused about scope or overloaded before concluding they are deliberately sandbagging.

*Used in:* [`mental_models/hanlon_razor.md`](mental_models/hanlon_razor.md)

---

### Hypothesis
A falsifiable, specific claim about causal relationships or predicted outcomes that can be tested against evidence. A good hypothesis states not only what you believe but what evidence would change your mind. Hypotheses structure investigation by forcing explicitness about what you are actually claiming.

*Example:* "We believe increasing onboarding email frequency from 2 to 5 messages will raise 30-day activation by at least 5 percentage points" is a testable hypothesis. "We think email can help" is not.

*Used in:* [`frameworks/probabilistic_reasoning.md`](frameworks/probabilistic_reasoning.md), [`critique_loops/assumption_testing.md`](critique_loops/assumption_testing.md)

---

## I

### Inversion
A problem-solving technique that addresses a goal by first reasoning about its opposite — how to guarantee failure, achieve the worst outcome, or destroy value — and then working backward to what must be avoided. Inversion often surfaces risks and constraints that forward reasoning misses.

*Example:* Instead of "How do we retain customers?" ask "How would we guarantee they leave?" Answers — ignoring support tickets, making cancellation easy, never improving the product — directly reveal the actions worth protecting against.

*Used in:* [`frameworks/inversion.md`](frameworks/inversion.md)

---

## J

### Jobs to Be Done (JTBD)
A framework that defines products and services by the functional, social, or emotional "job" a customer is trying to accomplish, rather than by product features or customer demographics. JTBD shifts focus from what customers buy to why they hire a solution — the progress they are trying to make.

*Example:* People don't buy a quarter-inch drill; they buy a quarter-inch hole (functional job). They may also be buying the confidence of doing the repair themselves (emotional job). Both jobs shape what product attributes actually matter.

*Used in:* [`problem_decomposition/jobs_to_be_done.md`](problem_decomposition/jobs_to_be_done.md)

---

## L

### Leverage Point
A place in a system where a small intervention produces large, lasting change in system behavior. Leverage points are counterintuitive — they are rarely where problems are most visible. High-leverage interventions often target feedback loop structures, goals, or paradigms rather than flows and stocks.

*Example:* In an organization struggling with slow decisions, the leverage point may not be "hire faster decision-makers" but "change the decision-making protocol so fewer decisions require escalation."

*Used in:* [`frameworks/systems_thinking.md`](frameworks/systems_thinking.md)

---

## M

### Map vs Territory
The distinction between a model, description, or representation of reality (the map) and reality itself (the territory). All maps are simplifications; the error is treating the map as if it were the territory — mistaking the model for the thing it describes. Good analysts track where their maps stop being accurate.

*Example:* A financial model that assumes linear growth is a map. When the market enters a recession, the territory diverges from the map — and decisions made as if the map were real become costly.

*Used in:* [`mental_models/map_vs_territory.md`](mental_models/map_vs_territory.md)

---

### MECE (Mutually Exclusive, Collectively Exhaustive)
A structuring principle for breaking a problem into categories or components such that no category overlaps with another (mutually exclusive) and together they cover the entire problem space (collectively exhaustive). MECE decompositions prevent double-counting and ensure nothing is omitted.

*Example:* Decomposing "revenue decline" into Customer Acquisition, Retention, and Expansion is MECE — a customer falls into exactly one category at any moment, and together the categories account for all revenue change.

*Used in:* [`problem_decomposition/issue_tree.md`](problem_decomposition/issue_tree.md)

---

### Moat
A durable, defensible competitive advantage that protects a business from rivals over time. Moats are structural, not temporary — they stem from factors like network effects, switching costs, proprietary assets, cost advantages, or regulatory protection. A wide moat means competitors cannot erode the advantage even with significant investment.

*Example:* A payments network with millions of merchants and cardholders has a two-sided network effect moat: a new entrant cannot easily replicate the value until it has both sides, creating a chicken-and-egg barrier.

*Used in:* [`analysis_modes/investor_mode.md`](analysis_modes/investor_mode.md), [`analysis_modes/strategist_mode.md`](analysis_modes/strategist_mode.md)

---

### Motivated Reasoning
The cognitive process of working backward from a desired conclusion to find evidence that supports it, rather than working forward from evidence to a conclusion. Motivated reasoning produces confident-sounding arguments that are systematically biased toward what the reasoner wants to be true.

*Example:* A team committed to launching in Q4 finds reasons to discount every risk raised in review — not because the risks are invalid but because acknowledging them would require delaying launch.

*Used in:* [`analysis_modes/red_team_mode.md`](analysis_modes/red_team_mode.md)

---

## O

### Occam's Razor
The principle that among competing explanations that account for the observed evidence equally well, prefer the simpler one — the explanation that requires fewer entities, assumptions, or ad hoc additions. Occam's Razor is a tiebreaker and heuristic, not a proof of truth.

*Example:* A website's traffic drops. Occam's Razor favors "a recent algorithm change penalized us" (one cause, well-documented pattern) over "a competitor launched a smear campaign that coincided with a technical issue and seasonal variation" before investigating.

*Used in:* [`mental_models/occams_razor.md`](mental_models/occams_razor.md)

---

### Opportunity Cost
The value of the best foregone alternative when a choice is made. Every decision to do X is implicitly a decision not to do Y; the opportunity cost of X is the value of Y. Opportunity cost is often invisible but always real — failing to account for it leads to systematically poor resource allocation.

*Example:* Using engineering capacity to build a low-priority internal tool has an opportunity cost equal to the value that capacity could have generated on the next best alternative — often a customer-facing feature with compounding returns.

*Used in:* [`mental_models/opportunity_cost.md`](mental_models/opportunity_cost.md)

---

## P

### Pre-Mortem / Post-Mortem
A **pre-mortem** is a prospective analysis conducted before a project begins: imagine the project has failed, then reason backward to identify the most likely causes of that failure. A **post-mortem** is a retrospective analysis conducted after a project ends (successfully or not) to identify what actually caused outcomes, good or bad. Pre-mortems surface risks while there is still time to mitigate them; post-mortems extract learning for future decisions.

*Example:* Pre-mortem before a product launch: "It's six months from now and we failed — what happened?" Common answers reveal the top three risks to monitor. Post-mortem after a delayed launch: "What actually caused the delay, and what process change prevents it next time?"

*Used in:* [`critique_loops/pre_mortem.md`](critique_loops/pre_mortem.md)

---

### Prior (Probability)
The probability assigned to a hypothesis before new evidence is observed. In Bayesian reasoning, the prior represents what you believed going in; evidence then updates the prior into a posterior. The prior should be set based on base rates and general knowledge, not on the specifics of the case at hand.

*Example:* Before conducting user research, your prior for "users will prefer Feature A over Feature B" might be 50/50 (genuine uncertainty) or 70/30 (based on analogous past tests). The research then updates that prior.

*Used in:* [`frameworks/probabilistic_reasoning.md`](frameworks/probabilistic_reasoning.md)

---

### Probability × Impact
A standard risk-scoring method in which each identified risk is rated on two dimensions — probability of occurrence and magnitude of impact — and the product (or product-equivalent) determines prioritization. High probability × high impact risks demand immediate mitigation; low × low risks are monitored or accepted.

*Example:* Risk: "Key supplier delays shipment." Probability: 40%. Impact if it occurs: project slips 6 weeks, costing $200K. P×I score drives this to the top of the risk register, warranting a backup supplier relationship.

*Used in:* [`decision_models/risk_analysis.md`](decision_models/risk_analysis.md)

---

### Prospective Hindsight
The cognitive technique of mentally projecting yourself to a point in the future where an outcome has already occurred, then reasoning backward to identify causes — as if you had hindsight about an event that hasn't happened yet. Prospective hindsight reduces optimism bias by making failure feel real and specific rather than abstract.

*Example:* "Imagine it's 18 months from now and this initiative has failed to reach its targets. What went wrong?" This framing generates more specific and actionable risks than "What could go wrong?"

*Used in:* [`critique_loops/pre_mortem.md`](critique_loops/pre_mortem.md)

---

### Proximate vs Root Cause
The **proximate cause** is the immediate, direct cause of an outcome — the last action in a causal chain. The **root cause** is the underlying systemic or structural factor that, if addressed, would prevent recurrence. Fixing proximate causes resolves symptoms; fixing root causes resolves the problem.

*Example:* Proximate cause of a server outage: a configuration file was pushed with an error. Root cause: the deployment process lacks automated validation of configuration syntax before push.

*Used in:* [`problem_decomposition/root_cause_analysis.md`](problem_decomposition/root_cause_analysis.md)

---

## R

### Red Team
A group or analytical stance that actively attempts to defeat, circumvent, or find fatal flaws in a plan, system, or argument — from the perspective of an adversary or skeptic. Red teaming originated in military planning (an opposing "red" force testing defenses) and is now used in strategic planning, security, and decision review to surface vulnerabilities that friendly analysis misses.

*Example:* Before submitting a funding proposal, a red team is asked: "If you were a skeptical investor trying to reject this, what are the three strongest arguments against it?"

*Used in:* [`analysis_modes/red_team_mode.md`](analysis_modes/red_team_mode.md)

---

### Reference Class
The set of comparable prior cases used to estimate the base rate of an outcome. Choosing the right reference class is non-trivial: too broad a class dilutes relevant features; too narrow a class produces insufficient data. The reference class is the foundation of outside-view forecasting.

*Example:* Estimating a software project's delivery time: the reference class "all software projects at this company in the last three years" may be appropriate; "all software projects in industry history" may be too broad; "this exact type of project" may be too narrow to have enough cases.

*Used in:* [`mental_models/base_rate_neglect.md`](mental_models/base_rate_neglect.md), [`frameworks/probabilistic_reasoning.md`](frameworks/probabilistic_reasoning.md)

---

### Regret Minimization
A decision framework that selects the option you will be least likely to regret, evaluated from a future vantage point. Jeff Bezos's formulation: project yourself to age 80 and ask which choice you would regret not having made. Regret minimization is especially useful for high-stakes, asymmetric decisions where conventional expected-value calculations feel inadequate.

*Example:* Deciding whether to leave a stable job to start a company: "Will 80-year-old me regret not having tried, or regret having tried and failed?" Often the answer is the former, which shifts the decision.

*Used in:* [`decision_models/regret_minimization.md`](decision_models/regret_minimization.md)

---

### Reversibility (One-Way / Two-Way Door)
A classification of decisions by how easily they can be undone. **Two-way door** decisions are reversible — you can try something and walk back if it fails, so speed and experimentation are appropriate. **One-way door** decisions are irreversible or very costly to undo — they warrant slower, more thorough deliberation. Conflating the two categories leads either to excessive caution on reversible decisions or to recklessness on irreversible ones.

*Example:* Changing a homepage headline is a two-way door: run a test, reverse if it hurts. Decommissioning a legacy database that holds historical records is a one-way door: once deleted, the data is gone.

*Used in:* [`decision_models/two_way_doors.md`](decision_models/two_way_doors.md)

---

## S

### Second-Order Effect
A consequence that arises not directly from an action but from the first-order effects of that action — the downstream ripple. Second-order thinking asks: "And then what?" First-order effects are usually visible and intended; second-order effects are often invisible, unintended, and decisive.

*Example:* First-order effect of lowering prices: more customers. Second-order effect: competitors respond with price cuts, margins compress industry-wide, and the original price-cutter gains no durable advantage while permanently damaging category economics.

*Used in:* [`frameworks/second_order_effects.md`](frameworks/second_order_effects.md)

---

### Signal vs Noise
The distinction between information that updates your understanding of a situation (signal) and random variation, irrelevant data, or distraction that does not (noise). In analysis, the challenge is not gathering more data but filtering signal from noise — correctly weighting new information against the base rate and prior.

*Example:* A single week of unusually high churn is probably noise in a subscription business with normal monthly variation. Three consecutive weeks of elevated churn from the same cohort is a signal worth investigating.

*Used in:* [`mental_models/signal_vs_noise.md`](mental_models/signal_vs_noise.md)

---

### Steelman
The strongest possible version of an opposing argument — the version that the proponent themselves would endorse as the best case for their position. Steelmanning is the opposite of strawmanning: instead of attacking the weakest form of an argument, you engage the strongest form. This improves the quality of critique and demonstrates intellectual honesty.

*Example:* The steelman of "don't build this feature" isn't "the team is lazy." It's "the feature addresses a symptom rather than the underlying need, so building it consumes resources while leaving the root problem unsolved."

*Used in:* [`frameworks/steelmanning.md`](frameworks/steelmanning.md)

---

### Stock vs Flow
A systems-thinking distinction between **stocks** (accumulated quantities at a point in time — inventory, knowledge, trust, cash on hand) and **flows** (rates of change that fill or drain stocks — production, learning, reputation damage, spending). System behavior is determined by stock levels; flows are how stocks change. Most visible activity in systems is flows; most system inertia resides in stocks.

*Example:* Customer trust is a stock; each positive interaction is an inflow, each service failure is an outflow. Trust is slow to build (stock accumulates gradually) and can drain quickly (large outflow from one serious failure).

*Used in:* [`frameworks/systems_thinking.md`](frameworks/systems_thinking.md)

---

### Strategic Fit
The degree to which an initiative, investment, or opportunity aligns with an organization's existing capabilities, competitive position, and long-term goals. High strategic fit means the opportunity leverages existing strengths and advances stated priorities; low strategic fit means pursuing it requires building from scratch or dilutes focus.

*Example:* A B2B SaaS company with deep enterprise sales expertise evaluating a consumer mobile app faces low strategic fit — the skills, channels, and economics are structurally different.

*Used in:* [`decision_models/prioritization_engine.md`](decision_models/prioritization_engine.md)

---

### Sunk Cost
A cost already incurred that cannot be recovered regardless of future decisions. Sunk costs are economically irrelevant to forward-looking decisions — only future costs and future benefits should determine what to do next. The sunk cost fallacy is continuing a losing course of action because of resources already spent.

*Example:* Continuing to develop a software product that no customers want because "we've already spent $2M on it" is the sunk cost fallacy. The $2M is gone either way; the question is whether continued investment creates future value.

*Used in:* [`mental_models/sunk_cost.md`](mental_models/sunk_cost.md)

---

### Synthesis
In dialectical reasoning, the resolution that emerges from the tension between thesis and antithesis — integrating what is valid in both while transcending the contradiction. Synthesis is not a compromise (splitting the difference) but a new position that reframes the original opposition. In general use, synthesis refers to integrating multiple perspectives or findings into a coherent whole.

*Example:* Thesis: "Centralize decision-making for consistency." Antithesis: "Decentralize for speed." Synthesis: "Centralize standards and principles; decentralize tactical execution within those boundaries."

*Used in:* [`frameworks/dialectical_thinking.md`](frameworks/dialectical_thinking.md)

---

### System (System 1 vs System 2 — Kahneman)
Daniel Kahneman's dual-process model of cognition. **System 1** is fast, automatic, associative, and heuristic — it produces intuitive judgments with low cognitive load but is prone to biases. **System 2** is slow, deliberate, analytical, and effortful — it can override System 1 but is easily fatigued and frequently deferred to System 1. Most cognitive errors arise when System 1 operates in domains that require System 2.

*Example:* Reading "12 × 13" and immediately knowing whether it's reasonable requires System 2 (deliberate calculation). Feeling that a confident speaker must be correct is a System 1 heuristic — fast but unreliable.

*Used in:* [`mental_models/base_rate_neglect.md`](mental_models/base_rate_neglect.md), [`frameworks/probabilistic_reasoning.md`](frameworks/probabilistic_reasoning.md)

---

### Symptom (vs Cause)
An observable manifestation of an underlying problem — the signal that something is wrong, not the reason it is wrong. Treating symptoms produces temporary relief; treating causes produces resolution. Distinguishing symptoms from causes is the central challenge in root cause analysis.

*Example:* Declining Net Promoter Score is a symptom. The cause might be degraded support quality, a recent pricing change, a product regression, or competitive pressure — each of which requires a different response.

*Used in:* [`problem_decomposition/root_cause_analysis.md`](problem_decomposition/root_cause_analysis.md)

---

## T

### TAM / SAM / SOM
A standard market-sizing framework. **TAM** (Total Addressable Market) is the total global revenue opportunity if a product captured 100% of its market. **SAM** (Serviceable Addressable Market) is the segment of TAM that your business model and go-to-market can realistically reach. **SOM** (Serviceable Obtainable Market) is the share of SAM you can realistically capture in a defined time period given competition and execution constraints. Each layer adds realism.

*Example:* Global enterprise software market (TAM: $500B) → North American mid-market HR software (SAM: $12B) → Realistically capturable with current sales capacity in 3 years (SOM: $80M).

*Used in:* [`decision_models/startup_idea_scoring.md`](decision_models/startup_idea_scoring.md)

---

### Thesis
The central claim or proposition being argued in a piece of analysis. In dialectical reasoning, the thesis is the first position that will be challenged by an antithesis. In investment or strategic analysis, the thesis is the core argument for why a decision or bet is correct — the one or two key beliefs, if true, that make the conclusion follow.

*Example:* Investment thesis: "Remote work infrastructure will remain permanently elevated relative to 2019 levels because hybrid work is now the default, and this company is the lowest-cost provider in a high-growth niche of that market."

*Used in:* [`frameworks/dialectical_thinking.md`](frameworks/dialectical_thinking.md)

---

## W

### Work Breakdown Structure (WBS)
A hierarchical decomposition of a project or scope into progressively smaller components — deliverables, work packages, and tasks — until each element is small enough to assign, estimate, and track. A WBS ensures nothing is omitted and provides the foundation for scheduling, resourcing, and risk identification.

*Example:* "Launch new product" breaks into Design, Engineering, Marketing, and Operations; Engineering breaks into Backend, Frontend, QA, and Infrastructure; Backend breaks into API, Database, and Authentication — each leaf node is an ownable work unit.

*Used in:* [`problem_decomposition/scope_decomposition.md`](problem_decomposition/scope_decomposition.md)

---

## Numbers / Special

### 5 Whys
An iterative interrogation technique for root cause analysis: ask "Why did this happen?" then ask "Why?" about the answer, repeating five times (or until the root cause is reached). The name reflects that five iterations typically moves from symptom to systemic cause, though the actual number needed varies. The technique prevents stopping at proximate causes.

*Example:* Machine broke → Why? Bearing failed → Why? No lubrication → Why? No maintenance schedule → Why? No one owned the task → Why? Roles were not defined at project start. Root cause: unclear ownership, not the bearing.

*Used in:* [`problem_decomposition/root_cause_analysis.md`](problem_decomposition/root_cause_analysis.md)
