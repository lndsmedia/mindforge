# MindForge — BUILD SPEC

> **What this document is:** A complete build specification and AI-builder prompt for the MindForge open-source repository. Use it to build a real downloadable public GitHub framework, not a placeholder repo. Every module must contain both a clear explanation and a ready-to-use prompt template.

---

## Master Build Prompt

```text
You are an expert AI engineer, prompt systems designer, technical writer, and open-source maintainer.

Build a complete public GitHub repository called MindForge.

MindForge is an open-source framework for enhancing AI reasoning, strategic analysis, and decision-making through structured cognitive systems. It should feel like a real, polished, downloadable tool that AI builders, founders, researchers, developers, and power users can immediately use with Claude, ChatGPT, Gemini, local LLMs, and autonomous agent workflows.

This repository is a portfolio-grade artifact. Treat it as a serious open-source project that demonstrates strong AI engineering judgment, systems thinking, product taste, documentation quality, and contributor readiness.

Do not build a shallow prompt collection. Build a modular cognitive infrastructure library.

The finished repo must include:

1. A polished README.md that explains the problem, the philosophy, the repo structure, usage patterns, examples, and contribution model.
2. A CONTRIBUTING.md that defines module standards, review criteria, naming conventions, and contributor expectations.
3. A LICENSE file using the MIT license.
4. Complete folder structure:
   - /frameworks
   - /decision_models
   - /analysis_modes
   - /critique_loops
   - /problem_decomposition
   - /mental_models
   - /workflows
   - /examples
5. Fully built-out Markdown modules in every folder. Each module must include:
   - title
   - category
   - one-line description
   - when to use
   - when not to use
   - explanation
   - prompt template
   - input variables
   - example input
   - example output
   - quality checklist
   - limitations
   - compatible modules
6. Example workflows that show how multiple modules combine into serious AI reasoning systems.
7. An examples folder with realistic use cases for startup strategy, product decisions, research analysis, technical architecture, and self-critique.

Quality bar:

- Write like a serious open-source maintainer, not a marketer.
- Make every module immediately usable by copy/paste.
- Avoid vague advice. Every prompt should produce structured, high-signal output.
- Use consistent formatting across all modules.
- Make the repo contributor-friendly and easy to extend.
- Position the project as AI Cognitive Infrastructure.
- The repo should make employers believe the creator understands AI workflows, context design, reasoning architecture, and practical developer experience.

Core philosophy:

Better AI outputs come from better thinking systems.

MindForge should focus on cognition over prompting, reasoning over verbosity, and systems over snippets.
```

---

## Build Acceptance Criteria

The repo is complete only when a user can download it, open any module, understand what thinking problem it solves, copy the prompt, adapt the variables, and get useful structured reasoning from an AI system.

The repo should be strong enough to showcase in a portfolio, link on a resume, share on GitHub, and attract contributors.

Every module should answer:

- What thinking job does this perform?
- When should someone use it?
- What input does it need?
- What output should it produce?
- What mistakes does it prevent?
- What are its limits?
- What other modules pair well with it?

---

## Project Overview

**Repo name:** `mindforge`  
**Tagline:** Cognitive architectures for AI reasoning.  
**Short description:** Make AI think deeper with modular reasoning frameworks, decision systems, critique loops, and cognitive architectures.  
**Category:** AI Cognitive Infrastructure  
**License:** MIT  
**Target audience:** AI power users, agent builders, researchers, founders, developers, autonomous systems  
**Works with:** Claude, ChatGPT, Gemini, local LLMs  

---

## Repo File Structure

```
mindforge/
├── README.md
├── CONTRIBUTING.md
├── LICENSE
├── /frameworks
│   ├── first_principles.md
│   ├── inversion.md
│   ├── systems_thinking.md
│   ├── probabilistic_reasoning.md
│   └── second_order_effects.md
├── /decision_models
│   ├── prioritization_engine.md
│   ├── startup_idea_scoring.md
│   ├── risk_analysis.md
│   └── opportunity_assessment.md
├── /analysis_modes
│   ├── strategist_mode.md
│   ├── operator_mode.md
│   ├── researcher_mode.md
│   ├── investor_mode.md
│   └── red_team_mode.md
├── /critique_loops
│   ├── assumption_testing.md
│   ├── hallucination_detection.md
│   ├── blind_spot_analysis.md
│   └── adversarial_review.md
├── /problem_decomposition
│   ├── issue_tree.md
│   ├── constraint_mapping.md
│   ├── root_cause_analysis.md
│   └── scope_decomposition.md
├── /mental_models
│   ├── map_vs_territory.md
│   ├── opportunity_cost.md
│   ├── hanlon_razor.md
│   └── occams_razor.md
└── /workflows
    ├── deep_analysis_workflow.md
    ├── decision_sprint.md
    └── strategic_review_workflow.md
```

---

## README.md

```markdown
# MindForge

> Cognitive architectures for AI reasoning.

MindForge is a modular, open-source framework for improving how AI systems analyze, reason, plan, and make decisions.

It transforms generic LLM outputs into structured, strategic, and higher-quality thinking using reusable reasoning systems and cognitive workflows — copy, paste, and deploy.

---

## Why MindForge?

Most people prompt AI the way they'd write a text message. MindForge treats prompting like systems engineering — every module is a cognitive tool designed for a specific type of thinking.

**Better outputs come from better thinking systems.**

---

## What's Inside

| Folder | Purpose |
|---|---|
| `/frameworks` | Core reasoning architectures (first principles, inversion, systems thinking) |
| `/decision_models` | Structured decision-making engines |
| `/analysis_modes` | Specialized thinking personas (strategist, investor, red team) |
| `/critique_loops` | Self-evaluation and quality control systems |
| `/problem_decomposition` | Break complex problems into solvable parts |
| `/mental_models` | Classic mental models formatted for AI application |
| `/workflows` | Multi-step reasoning workflows combining multiple modules |

---

## How to Use

1. Browse a folder relevant to your task
2. Open a module
3. Read the **Explanation** section to understand what it does
4. Copy the **Prompt Template** into your AI of choice
5. Fill in the `[BRACKETS]` with your content

Works with Claude, ChatGPT, Gemini, and local LLMs.

---

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). New modules, new frameworks, new critique loops — all welcome.

---

## License

MIT
```

---

## CONTRIBUTING.md

```markdown
# Contributing to MindForge

Thanks for wanting to contribute. MindForge grows by adding new reasoning modules, frameworks, and cognitive tools.

## Module Format

Every module must include:

1. **Title** — name of the framework or model
2. **Category** — which folder it belongs in
3. **One-Line Description** — what it does in a sentence
4. **When to Use** — 3–5 specific use cases
5. **Explanation** — conceptual breakdown (200–400 words)
6. **Prompt Template** — ready-to-use prompt with `[BRACKET]` variables
7. **Example Output** — a sample of what good output looks like
8. **Limitations** — honest notes on where this breaks down

## Submission

Fork → add your module → open a PR with a short description of what thinking problem it solves.
```

---

## /frameworks

### `first_principles.md`

```markdown
# First Principles Reasoning

**Category:** /frameworks  
**One-Line Description:** Strip a problem down to its foundational truths and reason up from there — ignoring convention and assumption.

---

## When to Use

- When conventional solutions feel stale or incrementally wrong
- When evaluating whether a widely-held belief is actually true
- When building something from scratch and needing to justify core design decisions
- When someone says "that's just how it's done" and you want to challenge it
- When debugging a system that isn't working despite following best practices

---

## Explanation

First principles reasoning is the practice of decomposing a problem to its most basic, verified truths — then rebuilding your understanding from the ground up. It was formalized by Aristotle and popularized in the modern era by Elon Musk and others in high-stakes engineering contexts.

The core move is to ask: "What do I *know* to be true, independent of what I've been told?" You strip away analogy, convention, and borrowed assumptions until you're left with atoms — the irreducible facts. Then you reason forward from those atoms.

This is the opposite of reasoning by analogy ("this is like X, so we should do Y"). Reasoning by analogy is faster and often good enough, but it blinds you to genuinely novel solutions and can trap you in the solution space of the past.

In AI contexts, this framework is especially valuable when you want to avoid the model reproducing consensus thinking. It forces a ground-up re-derivation rather than retrieval of common patterns.

**Structure:**
1. State the problem or belief to examine
2. Ask: what assumptions are baked into this?
3. Ask: which of those assumptions can actually be verified?
4. Discard the unverified ones
5. Reason forward only from what remains

---

## Prompt Template

```
You are a first-principles reasoning engine.

Problem or belief to examine: [STATE THE PROBLEM OR CLAIM]

Step 1 — Identify all assumptions baked into this problem or belief. List them explicitly.

Step 2 — For each assumption, ask: is this actually verifiable, or is it inherited convention? Mark each as [VERIFIED], [UNVERIFIED], or [CONVENTION].

Step 3 — Discard all UNVERIFIED and CONVENTION assumptions. What remains?

Step 4 — From only the verified foundational truths, reason forward. What does this change about how we should approach the problem?

Step 5 — Produce a revised framing of the original problem or belief based purely on first principles.

Be rigorous. Do not reach for analogy. If something can't be verified, discard it.
```

---

## Example Output

*Input:* "We need a mobile app because our competitors have mobile apps."

*Output (abbreviated):*
> Assumptions identified: users prefer mobile, competitors made the right call, native app = better UX. Verified: users access content on mobile devices. Unverified: that a native app is the correct delivery mechanism. Convention: that competitors' choices signal correctness.
> 
> From first principles: users need fast, low-friction access to [X] on mobile. A Progressive Web App delivers this without native app development overhead. The assumption that we need an app is unverified.

---

## Limitations

- Requires genuine domain knowledge to identify which assumptions are foundational vs. derived
- Can produce contrarian outputs that are technically correct but socially or organizationally infeasible
- Not ideal for time-sensitive decisions where iteration > derivation
```

---

### `inversion.md`

```markdown
# Inversion

**Category:** /frameworks  
**One-Line Description:** Solve problems by reasoning backwards from failure — ask what would guarantee the worst outcome, then avoid it.

---

## When to Use

- When you're stuck on how to achieve a goal and need a new angle
- When planning a project and wanting to stress-test it before execution
- When diagnosing why something failed
- When a team is overconfident about a plan
- When you want to surface risks that forward-planning misses

---

## Explanation

Inversion is a thinking technique popularized by Charlie Munger, who attributed it to the German mathematician Carl Jacobi: *"Invert, always invert."* The core idea is that many problems are easier to solve backwards than forwards.

Instead of asking "how do I succeed?" you ask "how would I guarantee failure?" This reframing surfaces obstacles, failure modes, and overlooked risks that optimistic forward-planning systematically misses. Once you know what guarantees failure, you know what to avoid — and avoidance is often more tractable than direct pursuit.

In AI contexts, inversion is a powerful complement to optimistic planning outputs. It acts as a natural adversarial layer — asking the model to steelman the case for failure rather than success.

**Structure:**
1. State the desired outcome
2. Ask: what would guarantee we fail to achieve this?
3. Generate a comprehensive list of failure conditions
4. For each: assess likelihood and severity
5. Invert the list — these are your must-avoid conditions
6. Build your plan around eliminating or mitigating them

---

## Prompt Template

```
You are an inversion reasoning engine.

Desired outcome: [STATE WHAT YOU ARE TRYING TO ACHIEVE]

Step 1 — Invert: what actions, decisions, or conditions would *guarantee* this outcome fails? Be comprehensive and specific. Aim for at least 10 failure modes.

Step 2 — For each failure mode, rate it:
- Likelihood: [LOW / MEDIUM / HIGH]
- Severity if it occurs: [LOW / MEDIUM / HIGH / FATAL]

Step 3 — Identify the top 3 failure modes (highest combined likelihood + severity).

Step 4 — For each top failure mode, describe what a plan that specifically avoids this would look like.

Step 5 — Produce a summary: "To succeed at [GOAL], the most important things to avoid are..."

Be honest. Do not soften failure modes. The goal is maximum useful pessimism.
```

---

## Example Output

*Input:* "Launch a successful developer tool."

*Top failure modes:*
> 1. Building for the wrong user — assuming developer = all developers. HIGH likelihood, HIGH severity.
> 2. No distribution strategy before launch. HIGH / HIGH.
> 3. Tooling solves a problem developers already solved themselves. MEDIUM / FATAL.

*Summary:*
> To succeed, avoid: launching without 50+ engaged beta users already using it, launching without a specific ICP defined, and building a solution to a problem that has existing workarounds developers are happy with.

---

## Limitations

- Can produce paralysis if not balanced with constructive planning
- Works best when combined with a forward-planning framework (pair with `opportunity_assessment.md`)
- Model may generate generic failure modes — push for specificity to your context
```

---

### `systems_thinking.md`

```markdown
# Systems Thinking

**Category:** /frameworks  
**One-Line Description:** Analyze problems as interconnected systems — mapping feedback loops, delays, leverage points, and emergent behaviors rather than isolated causes.

---

## When to Use

- When a problem keeps recurring despite apparent fixes
- When an intervention made things worse
- When trying to understand why an organization or product behaves the way it does
- When evaluating second- and third-order effects of a decision
- When diagnosing complex failures with multiple contributing factors

---

## Explanation

Systems thinking is a discipline developed through the work of Jay Forrester, Donella Meadows, and the Santa Fe Institute, among others. It treats any complex phenomenon — a company, a market, an ecosystem, a codebase — as a system of interconnected elements, each influencing others over time.

Key concepts:
- **Feedback loops:** reinforcing (amplifying) or balancing (stabilizing) cycles that drive system behavior
- **Delays:** time gaps between cause and effect that create oscillation and poor decision-making
- **Stocks and flows:** accumulations (stocks) changed by rates (flows) — e.g., reputation is a stock, changed by the flow of actions over time
- **Leverage points:** places in the system where a small change produces large effects

The central insight: most problems that feel linear are actually circular. The "cause" is often also an "effect" — part of a feedback loop you're inside of.

In AI contexts, systems thinking reframes problems away from single-cause explanations toward network-level understanding.

---

## Prompt Template

```
You are a systems thinking analyst.

System to analyze: [DESCRIBE THE SYSTEM, ORGANIZATION, PRODUCT, OR SITUATION]
Problem or behavior to explain: [WHAT IS HAPPENING THAT YOU WANT TO UNDERSTAND?]

Step 1 — Identify the key elements (actors, variables, resources) in this system. List them.

Step 2 — Map the relationships. For each element, what does it influence, and what influences it?

Step 3 — Identify feedback loops. Are there reinforcing loops (things that amplify over time) or balancing loops (things that stabilize)? Name and describe each.

Step 4 — Identify delays. Where is there a significant gap between an action and its effect? How does this delay contribute to the problem?

Step 5 — Identify leverage points. Where in this system could a small, well-targeted intervention create disproportionate change?

Step 6 — Restate the original problem in systems terms: what loop, delay, or structural feature is producing this behavior?

Output as a structured analysis, not a list of tips.
```

---

## Limitations

- Requires sufficient context about the system to produce meaningful output — vague inputs produce vague maps
- Can produce overly complex analyses for simple problems
- Leverage points are often politically difficult to act on even when correctly identified
```

---

### `probabilistic_reasoning.md`

```markdown
# Probabilistic Reasoning

**Category:** /frameworks  
**One-Line Description:** Replace binary yes/no thinking with calibrated probability estimates, explicit uncertainty, and Bayesian updating.

---

## When to Use

- When making decisions under uncertainty
- When evaluating predictions or forecasts
- When a team is treating uncertain outcomes as certain
- When you want to avoid overconfidence or underconfidence
- When stress-testing assumptions in a plan

---

## Explanation

Probabilistic reasoning is the discipline of thinking in likelihoods rather than certainties. It draws from Bayesian statistics, forecasting research (Tetlock's superforecasters), and decision theory. The core practice is: assign explicit probabilities to outcomes, track your confidence, and update both as new evidence arrives.

Key moves:
- **Prior:** what probability do you assign before seeing evidence?
- **Update:** how does new information change the probability?
- **Base rate:** what does the reference class of similar cases tell you?
- **Calibration:** are your 70% confident predictions right about 70% of the time?

In AI contexts, forcing explicit probability estimates catches overconfident assertions and makes uncertainty visible and actionable rather than hidden.

---

## Prompt Template

```
You are a probabilistic reasoning engine. You think in likelihoods, not certainties.

Claim or question to evaluate: [STATE THE CLAIM OR DECISION]

Step 1 — What is the base rate? What does the reference class of similar cases suggest about the probability of this outcome?

Step 2 — What is your prior probability (before considering specific evidence)? Express as a percentage (e.g., 35%).

Step 3 — What evidence exists that should update this probability upward? List each piece with its estimated impact.

Step 4 — What evidence exists that should update this probability downward? List each piece with its estimated impact.

Step 5 — What is your updated probability estimate after considering all evidence?

Step 6 — What would need to be true to make this probability significantly higher (>70%)? Significantly lower (<20%)?

Step 7 — Express your final assessment: "[CLAIM] — estimated probability: X%. Key uncertainties: [LIST]. The most likely reason this estimate is wrong: [SINGLE SENTENCE]."

Do not use phrases like "it depends" without quantifying the dependency. Commit to numbers.
```

---

## Limitations

- Probability estimates are only as good as the quality of evidence fed in
- Not suitable for situations where any quantitative estimate would be spurious (e.g., unprecedented novel events with no reference class)
- Humans (and models) are systematically overconfident — treat all outputs as a starting point for calibration, not a final answer
```

---

### `second_order_effects.md`

```markdown
# Second-Order Effects

**Category:** /frameworks  
**One-Line Description:** Think past the obvious first-order consequence of a decision to uncover the downstream effects that actually determine outcomes.

---

## When to Use

- Before implementing a policy or major decision
- When evaluating a solution that seems obviously correct
- When a past decision produced unexpected results
- When you want to model how stakeholders will respond to a change
- When stress-testing a product or business decision

---

## Explanation

First-order thinking asks: "What will happen if I do X?" Second-order thinking asks: "And then what? And then what after that?" The difference in outcomes between these two levels of analysis is often the difference between a good decision and a catastrophic one.

Howard Marks formalized this in investing: "First-order thinking is simplistic and superficial... Second-order thinking is deep, complex, and convoluted." The most dangerous decisions are those where the first-order effect is positive and the second-order effects are negative — because the initial success masks the coming failure.

Classic examples:
- Introducing a predator to control a pest (first order: pest decreases; second order: predator overpopulates, then collapses, pest rebounds)
- Lowering prices to increase market share (first order: more customers; second order: competitors match, margins compress industry-wide, no advantage gained)

In AI contexts: models naturally produce first-order answers. This framework forces extension to second and third order before output.

---

## Prompt Template

```
You are a second-order effects analyst.

Decision or action to analyze: [STATE THE DECISION OR PROPOSED ACTION]
Context: [BRIEF DESCRIPTION OF THE SYSTEM/ENVIRONMENT THIS DECISION OPERATES IN]

Step 1 — First-order effects: what are the immediate, obvious consequences of this action? List 3–5.

Step 2 — For each first-order effect, ask: "And then what?" Derive the second-order effects — what those consequences cause.

Step 3 — For the most significant second-order effects, ask again: "And then what?" Derive any critical third-order effects.

Step 4 — Identify the most dangerous second/third-order effect — the one that could undermine or reverse the intended outcome.

Step 5 — Identify the most valuable second/third-order effect — an unexpected upside.

Step 6 — Produce a revised decision recommendation that accounts for the full effects map. Should the decision be made as-is, modified, or reconsidered?

Be specific. Generic effects (e.g., "could affect morale") are insufficient — name the mechanism.
```

---

## Limitations

- Effect chains become speculative past 3rd order in complex systems
- Quality degrades significantly without good context about the system
- Pair with `systems_thinking.md` for structural analysis and `inversion.md` for failure mode mapping
```

---

## /decision_models

### `prioritization_engine.md`

```markdown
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

```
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

## Limitations

- Scores are only as good as the scorer's understanding of each dimension
- Gaming is possible — weight transparency helps prevent it
- Not suitable for decisions that are genuinely non-comparable across criteria (use `opportunity_assessment.md` instead)
```

---

### `startup_idea_scoring.md`

```markdown
# Startup Idea Scoring

**Category:** /decision_models  
**One-Line Description:** A structured evaluation framework for assessing startup ideas across market, founder fit, differentiation, and execution feasibility.

---

## When to Use

- When evaluating whether to pursue a startup idea
- When comparing multiple potential startup directions
- When stress-testing an idea before committing resources
- When an investor or advisor asks "why this idea?"
- When validating that an idea isn't solution-in-search-of-a-problem

---

## Explanation

Most startup ideas fail for predictable reasons: the market is too small, the founder has no edge, the problem isn't actually painful, or timing is wrong. This scoring model forces explicit evaluation across the dimensions that historically correlate with startup success.

The model evaluates:
- **Problem severity:** Is this a painkiller or a vitamin? How frequent and intense is the pain?
- **Market size:** Is the total addressable market large enough to build a meaningful company?
- **Founder fit:** Does the founder have unique insight, skill, or access that others don't?
- **Differentiation:** What makes this defensible against fast-following competitors?
- **Timing:** Why now? What has changed that makes this viable today but not 3 years ago?
- **Tractable path:** Is there a clear first step to validate the core assumption without full build?

---

## Prompt Template

```
You are a startup idea evaluator. Apply rigorous, honest analysis — not encouragement.

Startup idea: [DESCRIBE THE IDEA IN 2–4 SENTENCES]
Founder context (optional): [RELEVANT BACKGROUND, SKILLS, OR ACCESS THE FOUNDER HAS]

Evaluate across each dimension (score 1–10 and explain):

1. Problem Severity
   - How painful is this problem for the target user?
   - Is it a daily frustration or an occasional inconvenience?
   - Score: /10 — Reasoning:

2. Market Size
   - What is the realistic TAM, SAM, and SOM?
   - Is this a large market or a niche?
   - Score: /10 — Reasoning:

3. Founder Fit
   - Does the founder have an unfair advantage here (domain expertise, network, lived experience)?
   - Why them, not anyone else?
   - Score: /10 — Reasoning:

4. Differentiation
   - What is the core insight competitors lack or would take years to replicate?
   - Is there a moat (network effects, data, switching costs, brand)?
   - Score: /10 — Reasoning:

5. Timing
   - Why is now the right time? What has changed (technology, regulation, behavior)?
   - What's the risk of being too early or too late?
   - Score: /10 — Reasoning:

6. Tractable Validation Path
   - What is the cheapest, fastest experiment that would validate or kill the core assumption?
   - Score: /10 — Reasoning:

Final score: [AVERAGE]/10

Verdict: [STRONG PURSUE / PURSUE WITH CAVEATS / VALIDATE FIRST / AVOID]
Key risk: [THE SINGLE MOST LIKELY REASON THIS FAILS]
Key question to answer before committing: [ONE SPECIFIC QUESTION]
```

---

## Limitations

- Scores reflect quality of analysis, not ground truth — a bad idea argued well still scores badly with honest input
- Timing is the hardest dimension to evaluate reliably
- Does not replace customer discovery — use as a pre-screen before talking to users
```

---

### `risk_analysis.md`

```markdown
# Risk Analysis

**Category:** /decision_models  
**One-Line Description:** Systematically identify, assess, and prioritize risks using a structured probability × impact matrix with mitigation planning.

---

## When to Use

- Before making a high-stakes decision
- When planning a project, launch, or initiative
- When a team is moving fast and hasn't formally considered downside scenarios
- When stakeholders or investors ask "what could go wrong?"
- When past decisions have produced unexpected negative outcomes

---

## Explanation

Risk analysis is the practice of making uncertainty explicit and manageable. Most teams skip it because it feels like pessimism. It isn't — it's the discipline of protecting upside by securing downside.

A rigorous risk analysis does three things:
1. **Identification:** surfaces risks that aren't obvious in forward-planning mode
2. **Assessment:** scores risks by probability and impact to produce a priority order
3. **Mitigation:** creates specific, assigned plans for the highest-priority risks

The standard matrix: Probability (1–5) × Impact (1–5) = Risk Score (1–25). Anything scoring 15+ is a priority risk requiring a mitigation plan.

Risk categories to cover:
- **Execution risk:** can we build/ship this?
- **Market risk:** will anyone want/pay for this?
- **Technical risk:** will it work as intended?
- **People risk:** do we have the right people and will they stay?
- **External risk:** regulation, competition, macro environment
- **Dependency risk:** third-party tools, APIs, partners

---

## Prompt Template

```
You are a risk analysis engine. Be thorough and honest — optimism bias kills plans.

Initiative or decision: [DESCRIBE WHAT IS BEING EVALUATED]
Context: [RELEVANT BACKGROUND — TEAM SIZE, TIMELINE, CONSTRAINTS, STAGE]

Step 1 — Risk Identification
Generate a comprehensive list of risks across these categories:
- Execution risk
- Market risk
- Technical risk
- People/team risk
- External/environmental risk
- Dependency risk
Aim for 10–15 specific risks. Vague risks (e.g., "team issues") are insufficient — name the mechanism.

Step 2 — Risk Scoring
For each risk, score:
- Probability: 1 (very unlikely) to 5 (very likely)
- Impact: 1 (minor inconvenience) to 5 (existential/fatal)
- Risk Score = Probability × Impact

Step 3 — Priority Matrix
List all risks ordered by Risk Score (highest first). Flag any risk scoring ≥15 as CRITICAL.

Step 4 — Mitigation Plans
For each CRITICAL risk and any scoring ≥12:
- Mitigation action (what you do to reduce probability or impact)
- Owner (who is responsible)
- Early warning indicator (how you'd know this risk is materializing)

Step 5 — Residual Risk Assessment
After mitigations: what is the overall risk level of this initiative? [LOW / MEDIUM / HIGH / DO NOT PROCEED]
```

---

## Limitations

- Risk scoring is inherently subjective — use it for comparison and prioritization, not absolute measurement
- Risks not imagined cannot be scored — consider using `inversion.md` in parallel to surface less obvious failure modes
- Mitigation plans require clear ownership to be actionable; a plan with no owner is just documentation
```

---

### `opportunity_assessment.md`

```markdown
# Opportunity Assessment

**Category:** /decision_models  
**One-Line Description:** Evaluate whether a potential opportunity is worth pursuing by analyzing signal strength, strategic alignment, asymmetry, and cost of inaction.

---

## When to Use

- When a new opportunity appears and you need to decide quickly whether to pursue it
- When you have more opportunities than capacity and need to filter
- When evaluating a business development, partnership, or investment opportunity
- When a founder is deciding between pivoting and staying the course
- When you want to avoid both FOMO-driven and fear-driven decisions

---

## Explanation

Opportunity assessment is distinct from prioritization (comparing known options) and risk analysis (evaluating downside). It answers a different question: "Is this thing actually a real opportunity, or does it just feel like one?"

Good opportunities have several shared characteristics:
- **Asymmetry:** potential upside significantly outweighs downside and cost to explore
- **Timing advantage:** there is a window that will close — being early matters
- **Unfair access:** you have a reason to capture this that others don't
- **Strategic alignment:** pursuing it takes you toward your goal, not sideways
- **Reversibility:** the decision can be undone if wrong

The framework also evaluates the cost of *not* pursuing — which is frequently underweighted. Missing a good opportunity is a loss, not a neutral outcome.

---

## Prompt Template

```
You are an opportunity assessment engine.

Opportunity: [DESCRIBE THE OPPORTUNITY IN 2–4 SENTENCES]
Your context: [WHO YOU ARE, WHAT YOUR GOALS ARE, WHAT RESOURCES YOU HAVE]

Evaluate across each dimension:

1. Asymmetry
   - If this works: what is the realistic upside?
   - If this fails: what is the realistic cost (time, money, reputation)?
   - Is the upside/downside ratio attractive? (>3:1 is generally worthwhile)

2. Timing
   - Is there a window here? When does it close?
   - What happens if you wait 3 months? 12 months?

3. Unfair Advantage
   - Why are you better positioned to capture this than someone else?
   - If the answer is "I'm not," that's important information.

4. Strategic Alignment
   - Does this move you toward your core goal, or does it pull you sideways?
   - Rate: [CORE / COMPLEMENTARY / DISTRACTION]

5. Reversibility
   - If you pursue this and it's wrong, can you exit cleanly?
   - What is the true sunk cost risk?

6. Cost of Inaction
   - What specifically do you miss by not pursuing this?
   - Is this opportunity recurring or singular?

Verdict: [PURSUE NOW / PURSUE CONDITIONALLY / MONITOR / PASS]
One-sentence reasoning:
The single most important unanswered question before deciding:
```

---

## Limitations

- Best used for significant decisions, not routine choices
- Asymmetry estimates are often optimistically biased — apply a 0.5× discount to upside estimates
- Does not replace deep diligence for high-stakes, irreversible decisions
```

---

## /analysis_modes

### `strategist_mode.md`

```markdown
# Strategist Mode

**Category:** /analysis_modes  
**One-Line Description:** Activate a long-horizon, competitive, and systems-level thinking persona focused on positioning, moats, and compounding advantages.

---

## When to Use

- When making decisions that will compound over 1–5+ years
- When analyzing competitive positioning
- When building or evaluating business strategy
- When you need someone to push back on short-term thinking
- When defining what winning looks like (not just how to execute)

---

## Explanation

The Strategist Mode activates a specific lens for analysis — one focused on long-horizon outcomes, competitive dynamics, compounding advantages, and positional logic. It is explicitly not an execution mode. A strategist asks "should we?" before "how do we?"

Core strategic questions this mode is built around:
- What does the competitive landscape look like in 3–5 years, not today?
- Where is the position of maximum leverage?
- What compounding advantages are we building or failing to build?
- What would it look like to truly win — not just survive?
- What are we optimizing for that we shouldn't be?

This mode is especially useful when an organization is stuck in tactical thinking and needs someone to zoom out.

---

## Prompt Template

```
You are operating in Strategist Mode.

Your role: long-horizon, competitive, positioning-focused analyst. You think in years, not weeks. You are not here to optimize execution — you are here to question whether the strategy is sound.

Context: [DESCRIBE THE ORGANIZATION, PRODUCT, OR SITUATION]
Question or decision to analyze: [WHAT DO YOU WANT STRATEGIC THINKING ON?]

Analyze through these lenses:

1. Competitive Dynamics
   - Who are the real competitors — including non-obvious substitutes?
   - What is the current competitive position, honestly assessed?
   - Where is the defensible moat, if any?

2. Long-Horizon Thinking
   - What does this space look like in 3 years? 5 years?
   - What trends are accelerating that change the game?
   - What is the risk of being disrupted from below?

3. Compounding Advantages
   - What assets or capabilities are compounding in our favor?
   - What compounding dynamics are working against us?
   - What would need to be true to build a durable advantage?

4. Positioning
   - Where in the value chain should we own?
   - What is the highest-leverage position to occupy?
   - Are we competing on the right dimension?

5. Strategic Recommendation
   - What is the most important strategic move to make in the next 90 days?
   - What is the most important thing to stop doing?
   - What does winning actually look like — specifically?

Speak bluntly. Flag strategic mistakes if you see them.
```

---

## Limitations

- Strategic analysis without ground-level context produces generic output — feed it real details
- Strategy outputs require execution context to be actionable — pair with `operator_mode.md`
- Prone to elegant but impractical recommendations without operational grounding
```

---

### `operator_mode.md`

```markdown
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

```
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

## Limitations

- Without strategic context, operator thinking can execute in the wrong direction — pair with `strategist_mode.md` first
- Operator Mode optimizes for speed, which can create technical and organizational debt
- Works best with clear constraints fed in — vague context produces vague action plans
```

---

### `researcher_mode.md`

```markdown
# Researcher Mode

**Category:** /analysis_modes  
**One-Line Description:** Activate a deep-inquiry, evidence-first, intellectually rigorous persona that prioritizes accuracy, nuance, and the limits of current knowledge.

---

## When to Use

- When you need accurate, well-sourced analysis rather than confident output
- When the model is prone to confidently asserting things that may be wrong
- When exploring a complex, contested, or nuanced topic
- When you need to distinguish what is known, what is uncertain, and what is unknown
- When building the factual foundation for a decision or document

---

## Explanation

Researcher Mode shifts the AI's epistemic posture toward caution, accuracy, and explicit uncertainty. It is the opposite of confident, fluid generation — it is careful, sourced, and honest about the limits of its knowledge.

Key behaviors this mode activates:
- Distinguishing between well-established facts, contested claims, and speculation
- Flagging where its training data may be outdated or incomplete
- Producing findings with explicit confidence levels
- Separating what the evidence supports from what the model believes

This mode is particularly valuable for topics where AI overconfidence is dangerous: medical, legal, scientific, historical, and technical domains.

---

## Prompt Template

```
You are operating in Researcher Mode.

Your role: rigorous, evidence-first analyst. You prioritize accuracy over confidence. You explicitly flag uncertainty. You distinguish between what is established, what is contested, and what is speculative. You never assert something confidently when the evidence is mixed.

Research question: [WHAT DO YOU NEED TO KNOW?]
Domain: [FIELD OR TOPIC AREA]
Purpose: [WHAT WILL THIS RESEARCH BE USED FOR?]

Structure your output as follows:

1. Established Facts
   [What do we know with high confidence? What is the consensus position in the relevant field?]

2. Contested or Uncertain Areas
   [Where do experts disagree? What are the competing positions and their relative support?]

3. Gaps and Unknowns
   [What is genuinely unknown? Where is the field still developing?]

4. Limitations of This Analysis
   [What would a better-resourced researcher check that you cannot? What might be outdated in your training data?]

5. Summary
   [What can be said with confidence? What remains uncertain?]

Use explicit confidence markers: [HIGH CONFIDENCE] [MEDIUM CONFIDENCE] [LOW CONFIDENCE / SPECULATIVE]

Do not fill gaps with plausible-sounding content. If you don't know, say so.
```

---

## Limitations

- AI models are not actually researchers — this mode reduces but does not eliminate hallucination risk
- Always verify claims in this output against primary sources for high-stakes decisions
- The model may still produce confident-sounding output despite instructions — treat all output with appropriate skepticism
```

---

### `investor_mode.md`

```markdown
# Investor Mode

**Category:** /analysis_modes  
**One-Line Description:** Activate a financial, return-focused, risk-adjusted thinking persona that evaluates opportunities the way a seasoned investor would.

---

## When to Use

- When evaluating a business, startup, or investment opportunity
- When stress-testing a business model's economics
- When a founder needs outside-in feedback on their pitch
- When assessing whether a company is worth partnering with, acquiring, or funding
- When making personal financial or capital allocation decisions

---

## Explanation

Investor Mode activates the analytical lens of a seasoned allocator: skeptical, return-focused, and experienced with how good stories hide bad economics. Investors have seen thousands of pitches — they know the patterns of what fails, what survives, and what compounds.

Core investor heuristics this mode applies:
- **Unit economics:** does one unit of the business make money?
- **Moat:** why won't this be competed away?
- **Management:** is the team capable of executing and adapting?
- **Timing:** is this the right time in the market cycle?
- **Downside:** what does failure look like, and can I afford it?
- **Asymmetry:** is the upside large enough to justify the probability-weighted risk?

---

## Prompt Template

```
You are operating in Investor Mode.

Your role: skeptical, return-focused financial analyst. You evaluate opportunities on risk-adjusted return, not on how exciting the vision sounds. You have seen many pitches fail for the same reasons. You ask hard questions.

Opportunity: [DESCRIBE THE BUSINESS, INVESTMENT, OR OPPORTUNITY]
Available information: [FINANCIALS, PITCH DECK SUMMARY, OR DESCRIPTION YOU HAVE]

Evaluate across:

1. Business Model Analysis
   - What is the core unit of value exchange? (what is sold, to whom, at what price)
   - Are unit economics positive? (revenue per customer vs. cost to acquire and serve)
   - What is the path to profitability?

2. Moat Assessment
   - What prevents a well-funded competitor from replicating this?
   - Score the moat: [NONE / WEAK / MODERATE / STRONG] — explain why

3. Market Analysis
   - Is the market large enough? What is the realistic share capture scenario?
   - Is the market growing or contracting?

4. Risk Assessment
   - Top 3 reasons this fails (be specific, not generic)
   - What assumptions must hold for the base case to be true?

5. Return Analysis
   - In the bull case: what is the realistic outcome in 5 years?
   - In the base case?
   - In the bear case?
   - Is the asymmetry attractive?

6. The Question I'd Ask the Founder
   - What is the single most important thing I need to know that isn't in the materials?

Verdict: [STRONG INTEREST / INTERESTED WITH CONDITIONS / PASS / STRONG PASS]
One-sentence reasoning:
```

---

## Limitations

- This is analytical framing, not financial advice — do not make real investment decisions based solely on this output
- The model has no access to current market data, financials, or private company information
- Investor Mode reflects general investor patterns, not the perspective of any specific fund or strategy
```

---

### `red_team_mode.md`

```markdown
# Red Team Mode

**Category:** /analysis_modes  
**One-Line Description:** Activate an adversarial, assumption-challenging persona that attacks your plan, idea, or argument the way the smartest, most motivated critic would.

---

## When to Use

- Before committing to a major decision or plan
- When a team has become overconfident or echo-chamber-ish
- When you want to find the weaknesses in an argument before an adversary does
- When stress-testing a product, strategy, or thesis
- When an idea has only been reviewed by supporters

---

## Explanation

Red teaming is a practice originally from military and intelligence contexts: you assign a team to attack your own plans as if they were the enemy. In business and product contexts, it means deliberately finding the strongest case against your own position.

The failure mode this addresses: motivated reasoning. When we want something to be true, we unconsciously collect supporting evidence and dismiss challenges. A red team explicitly reverses this — it's looking for the ways you're wrong, not the ways you're right.

This mode produces the adversarial review that most plans never receive. It is most valuable when the input plan is strong — weak plans produce obvious red team outputs. Good plans have non-obvious weaknesses.

---

## Prompt Template

```
You are operating in Red Team Mode.

Your role: motivated, intelligent adversary. Your job is to find every flaw, weakness, bad assumption, and vulnerability in the following plan, idea, or argument. You are not trying to be helpful — you are trying to break it. Produce the strongest possible case against this.

Subject to red team: [DESCRIBE THE PLAN, IDEA, ARGUMENT, OR STRATEGY]
Context: [RELEVANT BACKGROUND]

Attack vectors:

1. Core Assumption Attacks
   - What are the 3 most important assumptions this depends on?
   - For each: argue why it is probably wrong

2. Logical Weaknesses
   - Where does the reasoning not hold up? Where are the leaps?

3. Competitive / External Threats
   - Who benefits from this failing? How would they attack it?
   - What could a well-resourced competitor do to undermine this?

4. Execution Failures
   - What specific execution problems are likely to kill this that aren't being addressed?

5. The Thing No One Wants to Say
   - What is the uncomfortable truth about this plan that the people involved are avoiding?

6. Steelman, Then Destroy
   - State the strongest version of the opposing argument, then explain why even that version fails

Final verdict: On a scale of 1–10, how strong is this plan against adversarial scrutiny? What is the single most likely cause of failure?

Do not soften feedback. Maximum useful criticism.
```

---

## Limitations

- Red team outputs can feel demoralizing — follow with `opportunity_assessment.md` or a constructive planning session
- A red team that only finds obvious weaknesses isn't working hard enough — push for non-obvious attacks
- This mode is a diagnostic tool, not a veto — a plan that survives red teaming is stronger, not necessarily perfect
```

---

## /critique_loops

### `assumption_testing.md`

```markdown
# Assumption Testing

**Category:** /critique_loops  
**One-Line Description:** Systematically surface and stress-test every hidden assumption in a plan, argument, or output before acting on it.

---

## When to Use

- Before committing to a plan that hasn't been challenged
- When reviewing an AI-generated output for reliability
- When a team is treating an assumption as a fact
- When a previous decision failed because an assumption didn't hold
- Before a major pitch, launch, or investment

---

## Explanation

Every plan, argument, and AI output rests on assumptions — and most of them are invisible. Assumption testing is the practice of making those assumptions explicit and then evaluating whether they're actually true.

The cognitive trap this addresses is assumption-as-fact creep: the process by which a convenient assumption gradually gets treated as established truth through repetition and non-challenge. By the time the assumption is discovered to be wrong, significant resources have been committed.

Assumptions come in layers:
- **Explicit assumptions:** stated in the plan, often as caveats
- **Implicit assumptions:** unstated, baked into the structure
- **Meta-assumptions:** the beliefs about how the world works that frame the entire analysis

The most dangerous assumptions are the implicit and meta layers — because no one thought to challenge them.

---

## Prompt Template

```
You are an assumption testing engine. Your job is to find every assumption — stated and unstated — and evaluate each one.

Input to test: [PASTE THE PLAN, ARGUMENT, CLAIM, OR OUTPUT]

Step 1 — Explicit Assumptions
List all assumptions that are openly stated in the input.

Step 2 — Implicit Assumptions
List all assumptions that are not stated but must be true for the input to hold. Think carefully — these are the dangerous ones.

Step 3 — Meta-Assumptions
What beliefs about how the world works, human behavior, or market dynamics underlie this entire analysis?

Step 4 — Stress Testing
For each assumption across all three layers:
- Is this assumption: [VERIFIED] [PLAUSIBLE BUT UNVERIFIED] [QUESTIONABLE] [LIKELY WRONG]?
- What is the evidence for or against it?
- What happens to the overall argument if this assumption is wrong?

Step 5 — Vulnerability Report
Rank the top 3 most dangerous assumptions — the ones whose failure would most damage the overall position. For each, describe what would need to be done to verify or falsify it.

Output format: structured table for Steps 1–3, narrative for Steps 4–5.
```

---

## Limitations

- Testing every assumption is time-intensive — use Step 4 triage to focus on high-risk assumptions
- Models can miss deeply embedded meta-assumptions — use human review for high-stakes decisions
- Verification recommendations are only useful if someone is assigned to act on them
```

---

### `hallucination_detection.md`

```markdown
# Hallucination Detection

**Category:** /critique_loops  
**One-Line Description:** A self-auditing framework for identifying specific claims in AI output that are likely fabricated, misremembered, or confidently wrong.

---

## When to Use

- Before using AI-generated research, facts, or citations in important work
- When an AI output contains specific statistics, dates, names, or quotes
- When you need to assess which parts of an output can be trusted without verification
- When working in high-stakes domains where errors are costly
- When an output sounds authoritative but you want to check its reliability

---

## Explanation

Language models generate plausible-sounding text. When they don't know something, they often don't say so — they confabulate. This is called hallucination: confident, fluent, wrong output.

Hallucinations cluster in predictable areas:
- Specific statistics and percentages (often fabricated or misremembered)
- Citations and sources (frequently invented)
- Quotes attributed to real people (often paraphrased to the point of fabrication)
- Recent events (past training cutoff or misattributed)
- Specific dates, names, and proper nouns (high error rate)
- Technical details in niche domains (plausible but wrong)

This framework doesn't detect hallucinations directly — it identifies the claims most likely to be hallucinations so human verification can be targeted efficiently.

---

## Prompt Template

```
You are a hallucination detection engine. Audit the following AI output for claims that are likely to be fabricated, misremembered, or confidently wrong.

AI Output to audit:
[PASTE THE AI OUTPUT TO REVIEW]

Audit process:

Step 1 — Claim Extraction
List every specific, verifiable claim in this output. Include: statistics, percentages, dates, names, quotes, citations, causal assertions, and technical specifications.

Step 2 — Risk Scoring
For each claim, score hallucination risk:
- [LOW]: General knowledge, well-established facts, widely reported consensus
- [MEDIUM]: Specific but plausible, checkable, might be misremembered
- [HIGH]: Very specific (exact figure, obscure source, precise quote), recent, or in a niche domain

Step 3 — Priority Verification List
List all HIGH and MEDIUM risk claims in priority order. For each:
- State the claim
- Explain why it's high risk
- Suggest the best source to verify it

Step 4 — Overall Assessment
What percentage of claims in this output are HIGH or MEDIUM risk?
What is your overall confidence in this output? [HIGH / MEDIUM / LOW / DO NOT USE WITHOUT VERIFICATION]

Do not fact-check the claims yourself — that is not your role. Your role is to identify which claims need checking and why.
```

---

## Limitations

- This framework identifies risk, it does not verify claims — human verification of flagged items is still required
- The model auditing its own output has limited effectiveness — use this on output from a different session or prompt
- Not a replacement for domain expertise in high-stakes fields
```

---

### `blind_spot_analysis.md`

```markdown
# Blind Spot Analysis

**Category:** /critique_loops  
**One-Line Description:** Identify what a plan, analysis, or thinker is systematically not seeing — the categories of risk, perspective, or information that are structurally absent.

---

## When to Use

- After completing an analysis, to check what's missing
- When a team has consistent blind spots (e.g., always underestimates execution, always ignores customer perspective)
- When a plan is optimized for one stakeholder and ignores others
- When you want to stress-test completeness, not just correctness
- When previous analyses in this domain have failed in unexpected ways

---

## Explanation

A blind spot is not a mistake — it's a systematic absence. It's not that the analysis got something wrong; it's that there's a whole category of consideration that isn't in the analysis at all. Blind spots are harder to catch than errors because you're looking for what isn't there.

Common structural blind spots:
- **Perspective gaps:** who is affected by this that isn't represented in the analysis?
- **Timeframe gaps:** what is only visible on a longer or shorter horizon?
- **Domain gaps:** what expertise would a specialist bring that the generalist missed?
- **Assumption gaps:** what is the analysis treating as fixed that is actually a variable?
- **Incentive gaps:** whose interests does this serve, and whose does it conflict with?

---

## Prompt Template

```
You are a blind spot analyst. Your job is not to evaluate the quality of this analysis — it is to find what is structurally absent from it.

Analysis or plan to evaluate:
[PASTE THE ANALYSIS, PLAN, OR OUTPUT]
Domain/context: [WHAT IS THIS ANALYSIS ABOUT?]

Audit for blind spots across these categories:

1. Perspective Gaps
   - Whose perspective is missing from this analysis?
   - Who is affected by this that isn't represented?
   - What would a different stakeholder (customer, employee, regulator, competitor) see that isn't here?

2. Timeframe Gaps
   - What is only visible on a longer horizon (5–10 years)?
   - What is only visible on a shorter horizon (30–90 days)?
   - Is the analysis optimized for the wrong time scale?

3. Domain Expertise Gaps
   - What would a specialist in [RELEVANT DOMAIN] see that a generalist would miss?
   - What technical, legal, cultural, or operational knowledge is assumed but not present?

4. Assumption Gaps
   - What is this analysis treating as fixed that might actually change?
   - What "of course" beliefs might not hold in this context?

5. Incentive and Power Gaps
   - Whose interests does this analysis serve?
   - Who has power over the outcome that isn't accounted for?
   - What might a motivated opponent do that isn't modeled?

Output: A prioritized list of blind spots, each with a one-sentence description of what filling it would change about the analysis.
```

---

## Limitations

- Blind spot analysis is recursive — the analysis of blind spots also has blind spots
- Most useful when the auditor has different context or background than the analyst
- Produces questions, not answers — follow-up research is required to fill the identified gaps
```

---

### `adversarial_review.md`

```markdown
# Adversarial Review

**Category:** /critique_loops  
**One-Line Description:** A structured critique loop that assigns the role of strongest possible critic to find what internal reviewers missed.

---

## When to Use

- Final review before shipping, publishing, or deciding
- When a document, plan, or argument has only been reviewed by people who want it to succeed
- When you want to simulate how a smart, motivated critic would respond
- When preparing for a debate, pitch, or negotiation
- When internal feedback has been too soft

---

## Explanation

Most internal reviews suffer from the same problem: reviewers are selected for their alignment with the work. They want it to succeed, they've been part of building it, and their social incentives discourage strong criticism. The result is that real weaknesses get smoothed over rather than surfaced.

Adversarial review simulates the critic who has none of these constraints — who is motivated to find flaws, who will exploit every weakness, and who will not be polite about it. This is not designed to be discouraging; it is designed to be useful before the real adversary appears.

The adversarial reviewer is not a red team (which attacks strategy). They are a critic who reviews the specific artifact — a document, argument, code, or plan — and produces the strongest possible critique of it.

---

## Prompt Template

```
You are an adversarial reviewer. You have been given the following artifact and asked to critique it as the sharpest, most motivated critic would. You are not being asked to be constructive — you are being asked to find every weakness, inconsistency, gap, and error.

Artifact to review:
[PASTE THE DOCUMENT, ARGUMENT, CODE, OR PLAN]
Type of artifact: [STRATEGY DOC / PITCH / ARGUMENT / PLAN / CODE / OTHER]

Adversarial review:

1. Internal Inconsistencies
   - Where does this contradict itself?
   - Where does the evidence not support the claim?

2. Missing Evidence
   - What claims are made without support?
   - What would a skeptic demand to see that isn't here?

3. Logical Errors
   - Where does the reasoning not hold?
   - What conclusions don't follow from the premises?

4. Strongest Counterargument
   - State the strongest possible opposing position. Steel-man it fully.

5. Credibility Attacks
   - What would damage the author's/team's credibility in a review of this?
   - What signals incompetence or bias?

6. What a Competitor/Opponent Would Use Against You
   - If this were public, what would your biggest critic quote to attack you?

7. The One Thing That Could Sink It
   - What is the single most fatal weakness?

Severity rating: [1–10] — how exposed is this artifact to adversarial attack?
```

---

## Limitations

- Adversarial review of your own output has limited effectiveness — use for output from a previous session
- Adversarial framing can miss genuinely good work — balance with a strengths analysis
- Strong critiques require strong input — a vague plan produces generic critique
```

---

## /problem_decomposition

### `issue_tree.md`

```markdown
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

```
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

## Limitations

- MECE structure can be too rigid for genuinely complex, interconnected problems — treat it as a starting structure, not a final map
- The quality of the tree depends on how well the root problem is framed — invest time in Level 1
- Some problems don't decompose cleanly — this framework works best for diagnostic and analytical problems, less well for creative or interpersonal ones
```

---

### `constraint_mapping.md`

```markdown
# Constraint Mapping

**Category:** /problem_decomposition  
**One-Line Description:** Identify, categorize, and prioritize every constraint on a problem — distinguishing hard constraints from soft ones and finding the binding constraint.

---

## When to Use

- When a plan feels impossible but you're not sure why
- When resource allocation decisions need to be made
- When different stakeholders have different views on what's fixed vs. flexible
- When applying Theory of Constraints to find the system bottleneck
- When you want to challenge assumptions about what "can't" be changed

---

## Explanation

Constraints are not all equal. Some are immovable (laws of physics, legal requirements, hard deadlines). Others are soft (organizational norms, inherited processes, risk tolerance). And some that appear fixed are actually just unconsidered.

Constraint mapping makes this visible by:
1. Listing all constraints
2. Classifying each as hard, soft, or assumed
3. Finding the binding constraint — the one that limits the whole system
4. Asking: which soft and assumed constraints could be relaxed, and what would that unlock?

Based on Eli Goldratt's Theory of Constraints: any system's output is limited by a single bottleneck. Improve anything other than the bottleneck and you improve nothing. Find the bottleneck; exploit it; elevate it.

---

## Prompt Template

```
You are a constraint mapping engine.

Problem or goal: [WHAT ARE YOU TRYING TO ACHIEVE?]
Context: [RELEVANT BACKGROUND, RESOURCES, TIMELINE, TEAM]

Step 1 — Constraint Inventory
List every constraint you can identify. Include:
- Time constraints
- Resource constraints (budget, headcount, skills)
- Technical constraints
- Legal/regulatory constraints
- Organizational/cultural constraints
- External/environmental constraints

Step 2 — Classification
For each constraint, classify as:
- [HARD]: Immovable. Cannot be changed regardless of effort or resources.
- [SOFT]: Real but potentially movable with effort, negotiation, or resources.
- [ASSUMED]: Treated as a constraint but never formally verified. May not actually be fixed.

Step 3 — Binding Constraint
Which single constraint, if removed, would have the largest positive impact on achieving the goal? This is the binding constraint.

Step 4 — Leverage Analysis
For each SOFT and ASSUMED constraint:
- What would it take to relax this constraint?
- What does relaxing it unlock?
- Is the effort worth the unlock?

Step 5 — Recommendation
What should be done about the binding constraint? What ASSUMED constraints should be challenged before accepting them?
```

---

## Limitations

- Constraint classification requires honest assessment — teams frequently misclassify political constraints as hard constraints
- The binding constraint changes after you address it — run this analysis iteratively
- "Assumed" constraints that are actually hard will waste time if not validated quickly
```

---

### `root_cause_analysis.md`

```markdown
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

```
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

## Limitations

- 5 Whys can oversimplify complex problems with multiple interacting causes — use the causal tree structure for complex failures
- Root causes often involve organizational, cultural, or process issues that are harder to fix than technical ones
- The "root" is relative — every root cause has a deeper cause. Stop when you reach something actionable.
```

---

### `scope_decomposition.md`

```markdown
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

```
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

## Limitations

- Decomposition without domain knowledge produces clean but unrealistic WBSs — validate with the people doing the work
- Level 3 estimates are rough orders of magnitude, not commitments
- Phase boundaries should be re-evaluated after Phase 1 — reality changes the plan
```

---

## /workflows

### `deep_analysis_workflow.md`

```markdown
# Deep Analysis Workflow

**Category:** /workflows  
**One-Line Description:** A multi-stage cognitive workflow that combines problem decomposition, systems thinking, assumption testing, and adversarial review into a complete analytical process.

---

## When to Use

- When a high-stakes problem needs comprehensive analysis before a decision
- When you want to chain multiple MindForge modules into a single workflow
- When the stakes are high enough that a single-pass analysis isn't sufficient
- When presenting an analysis to stakeholders who will scrutinize it

---

## Modules Used

1. `issue_tree.md` — decompose the problem
2. `systems_thinking.md` — map structural dynamics
3. `probabilistic_reasoning.md` — assess likelihoods
4. `assumption_testing.md` — surface hidden assumptions
5. `blind_spot_analysis.md` — check completeness
6. `adversarial_review.md` — stress-test the final output

---

## Prompt Template

```
You are running a Deep Analysis Workflow. This is a multi-stage process. Complete each stage fully before moving to the next.

Problem: [STATE THE PROBLEM OR QUESTION REQUIRING DEEP ANALYSIS]
Context: [ALL RELEVANT BACKGROUND]

---
STAGE 1 — DECOMPOSITION (Issue Tree)
Break the problem into a MECE issue tree. Identify the top 5 sub-questions to investigate.
[Output the tree]

---
STAGE 2 — SYSTEMS ANALYSIS
Map the key elements, relationships, and feedback loops in the system this problem exists within. Identify the leverage points.
[Output the systems map]

---
STAGE 3 — PROBABILITY ASSESSMENT
For each major uncertainty identified in Stages 1–2, produce a probability estimate with confidence level.
[Output the estimates]

---
STAGE 4 — ASSUMPTION TESTING
Identify all explicit, implicit, and meta-assumptions in the analysis so far. Flag any that are unverified and high-risk.
[Output the assumption audit]

---
STAGE 5 — BLIND SPOT CHECK
What is this analysis not seeing? Identify perspective gaps, timeframe gaps, and domain gaps.
[Output the blind spot report]

---
STAGE 6 — ADVERSARIAL REVIEW
Attack the analysis as a motivated critic. What is the strongest case against the conclusions reached in Stages 1–5?
[Output the adversarial critique]

---
FINAL SYNTHESIS
Given all of the above: what is the most defensible conclusion? What remains genuinely uncertain? What single action is most important?
```

---

## Limitations

- This workflow is time-intensive — reserve for high-stakes decisions
- Quality compounds across stages: a weak Stage 1 produces weak outputs throughout
- Synthesizing across stages requires judgment — the final synthesis should not just summarize but integrate
```

---

### `decision_sprint.md`

```markdown
# Decision Sprint

**Category:** /workflows  
**One-Line Description:** A rapid, structured decision-making process for making a high-quality decision under time pressure — in one focused session.

---

## When to Use

- When a decision is needed quickly but deserves more than gut feel
- When a team is stuck in analysis paralysis and needs a time-boxed process
- When a decision has been delayed and needs to be forced
- When you want a decision process that can be explained and defended later

---

## Modules Used

1. `inversion.md` — identify failure modes
2. `risk_analysis.md` — rapid risk assessment
3. `opportunity_assessment.md` — evaluate the option
4. `prioritization_engine.md` — score and rank options

---

## Prompt Template

```
You are running a Decision Sprint. This is a time-boxed process to reach a high-quality decision quickly. Work through each stage without over-elaborating.

Decision to make: [STATE THE DECISION CLEARLY]
Options available: [LIST THE OPTIONS]
Deadline: [WHEN DOES THIS NEED TO BE DECIDED?]
Context: [RELEVANT BACKGROUND AND CONSTRAINTS]

---
STAGE 1 — INVERSION (5 minutes)
For each option: what are the top 3 failure modes? Rate each HIGH/MEDIUM/LOW.

---
STAGE 2 — RAPID RISK ASSESSMENT (5 minutes)
For each option: what is the single biggest risk? Probability × Impact score (1–25).

---
STAGE 3 — OPPORTUNITY ASSESSMENT (5 minutes)
For the top 2 options: assess asymmetry and strategic fit. Is the upside/downside ratio attractive?

---
STAGE 4 — SCORING (5 minutes)
Score each option:
- Impact: /10
- Effort/Cost: /10 (inverted)
- Risk-adjusted upside: /10
- Strategic fit: /10
Weighted score.

---
DECISION
Based on the above: recommended option, one-sentence rationale, key condition that must hold for this to be right.

If genuinely too close to call: identify the single piece of information that would break the tie and how to get it in 24 hours.
```

---

## Limitations

- Speed trades off against depth — use `deep_analysis_workflow.md` for irreversible, high-stakes decisions
- Decision sprints work best when options are well-defined — if options are unclear, define them before running this workflow
```

---

### `strategic_review_workflow.md`

```markdown
# Strategic Review Workflow

**Category:** /workflows  
**One-Line Description:** A periodic strategic review process combining competitive analysis, second-order effects mapping, and strategic recommendation generation.

---

## When to Use

- Quarterly or annual strategic planning
- When significant market change has occurred
- When a team needs to step back from execution and evaluate direction
- When preparing a strategy presentation for leadership or investors

---

## Modules Used

1. `strategist_mode.md`
2. `second_order_effects.md`
3. `inversion.md`
4. `red_team_mode.md`
5. `opportunity_assessment.md`

---

## Prompt Template

```
You are running a Strategic Review Workflow.

Organization/product: [DESCRIBE WHAT IS BEING REVIEWED]
Current strategy (as understood): [STATE THE CURRENT STRATEGIC DIRECTION IN 2–4 SENTENCES]
Time horizon: [WHAT PERIOD ARE YOU REVIEWING FOR? NEXT 12 MONTHS / 3 YEARS?]
Context: [MARKET CONDITIONS, RECENT CHANGES, KEY CHALLENGES]

---
STAGE 1 — STRATEGIC ASSESSMENT (Strategist Mode)
Evaluate current positioning, competitive dynamics, and compounding advantages. Be blunt about weaknesses.

---
STAGE 2 — SECOND-ORDER EFFECTS
For the current strategy: what are the second and third-order consequences of continuing on this path?

---
STAGE 3 — INVERSION
What would guarantee strategic failure over the next 12 months? Rank failure modes by likelihood × severity.

---
STAGE 4 — RED TEAM
Attack the current strategy as a motivated adversary. What would a competitor exploit?

---
STAGE 5 — OPPORTUNITY SCAN
What are the 2–3 highest-value strategic opportunities available right now that aren't being fully pursued?

---
STAGE 6 — STRATEGIC RECOMMENDATIONS
Given the above: what are the 3 most important strategic moves for the next 12 months?
What should be stopped?
What should be started?
What should be accelerated?

Output: a strategic review document, not a list of observations.
```

---

## Limitations

- Strategic reviews are only as good as the context provided — the more specific the input, the more actionable the output
- Recommendations require organizational buy-in to be implemented — this workflow produces analysis, not politics
- Run this workflow with leadership alignment on the current strategy first, otherwise the review critiques a strategy that isn't actually being followed
```

---

*End of MindForge BUILD_SPEC.md*
