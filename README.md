# MindForge

> Cognitive architectures for AI reasoning.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Contributions Welcome](https://img.shields.io/badge/contributions-welcome-brightgreen.svg)](CONTRIBUTING.md)
[![Made with Claude](https://img.shields.io/badge/made%20with-Claude-blueviolet.svg)](https://anthropic.com)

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

## Quickstart

This walkthrough uses `frameworks/first_principles.md` to show the full flow.

**Step 1 — Open the module**

Navigate to `/frameworks/first_principles.md`. Read the **When to Use** and **Explanation** sections to confirm this is the right tool for your problem.

**Step 2 — Copy the prompt template**

Copy the full prompt block from the **Prompt Template** section:

```
You are a first-principles reasoning engine.

Problem or belief to examine: [STATE THE PROBLEM OR CLAIM]

Step 1 — Identify all assumptions baked into this problem or belief...
...
```

**Step 3 — Paste into your AI and fill in the variable**

Open Claude, ChatGPT, or your preferred LLM. Paste the template and replace `[STATE THE PROBLEM OR CLAIM]` with your actual input. For example:

> `Problem or belief to examine: We need to build a native mobile app because all our competitors have one.`

**Step 4 — What you get back**

The model will walk through each step — surfacing assumptions, classifying them as verified, unverified, or convention, discarding the unverified ones, and reasoning forward from what remains. In this example, it would likely challenge whether a native app is the correct delivery mechanism versus a Progressive Web App, and explain why competitor behavior is not itself evidence of correctness.

That's the pattern for every module in this repo.

---

## Quick Start by Use Case

Not sure where to begin? Start here.

| Situation | Start with |
|---|---|
| I need to decide between competing options | `decision_models/prioritization_engine.md` |
| Major life or career decision | `decision_models/regret_minimization.md` |
| I'm about to commit irreversible resources | `decision_models/two_way_doors.md` + `critique_loops/pre_mortem.md` |
| I'm stress-testing a strategic plan | `workflows/strategic_review_workflow.md` |
| I'm reviewing AI-generated content | `critique_loops/hallucination_detection.md` + `critique_loops/blind_spot_analysis.md` |
| I'm interpreting why a metric moved | `mental_models/signal_vs_noise.md` + `problem_decomposition/root_cause_analysis.md` |
| I'm hiring or evaluating people | `mental_models/base_rate_neglect.md` + `frameworks/inversion.md` |
| I'm building or evaluating a product | `problem_decomposition/jobs_to_be_done.md` + `decision_models/opportunity_assessment.md` |

---

## Resources

- [Cheatsheet](CHEATSHEET.md) — one-page module reference
- [Glossary](GLOSSARY.md) — definitions of cross-cutting terms
- [Module Map](docs/MODULE_MAP.md) — visual diagram of how modules relate
- [Changelog](CHANGELOG.md) — what's changed
- [Build Spec](docs/BUILD_SPEC.md) — the original specification

---

## Modules Index

### /frameworks

| Module | Description |
|---|---|
| `first_principles.md` | Strip a problem to its foundational truths and reason up from there, ignoring convention and assumption |
| `inversion.md` | Solve problems by reasoning backwards from failure — ask what would guarantee the worst outcome, then avoid it |
| `systems_thinking.md` | Analyze problems as interconnected systems, mapping feedback loops, delays, leverage points, and emergent behaviors |
| `probabilistic_reasoning.md` | Replace binary yes/no thinking with calibrated probability estimates, explicit uncertainty, and Bayesian updating |
| `second_order_effects.md` | Think past the obvious first-order consequence of a decision to uncover the downstream effects that actually determine outcomes |
| `steelmanning.md` | Build the strongest version of an opposing argument before evaluating or responding to it — anything less is engaging with a weaker opponent than reality presents |
| `dialectical_thinking.md` | Move beyond either/or framings by stating a position, its strongest opposite, and the higher-order synthesis that preserves what each gets right |

### /decision_models

| Module | Description |
|---|---|
| `prioritization_engine.md` | A structured multi-criteria scoring system for ranking competing options by impact, effort, urgency, and strategic fit |
| `startup_idea_scoring.md` | A structured evaluation framework for assessing startup ideas across market, founder fit, differentiation, and execution feasibility |
| `risk_analysis.md` | Systematically identify, assess, and prioritize risks using a probability × impact matrix with mitigation planning |
| `opportunity_assessment.md` | Evaluate whether a potential opportunity is worth pursuing by analyzing signal strength, strategic alignment, asymmetry, and cost of inaction |
| `two_way_doors.md` | Classify a decision by reversibility before deciding how much process to apply — most decisions are two-way doors that deserve speed, not rigor |
| `regret_minimization.md` | For high-stakes irreversible decisions, project yourself decades forward and choose the option whose absence you would regret most |

### /analysis_modes

| Module | Description |
|---|---|
| `strategist_mode.md` | Activate a long-horizon, competitive, systems-level thinking persona focused on positioning, moats, and compounding advantages |
| `operator_mode.md` | Activate an execution-focused, constraint-aware persona that translates plans into concrete next actions |
| `researcher_mode.md` | Activate a deep-inquiry, evidence-first persona that prioritizes accuracy, nuance, and the limits of current knowledge |
| `investor_mode.md` | Activate a financial, return-focused, risk-adjusted thinking persona that evaluates opportunities the way a seasoned investor would |
| `red_team_mode.md` | Activate an adversarial, assumption-challenging persona that attacks your plan the way the smartest, most motivated critic would |
| `contrarian_mode.md` | Sustained analytical stance that questions the dominant frame — not for the sake of disagreement, but to surface valuable views that consensus suppresses |

### /critique_loops

| Module | Description |
|---|---|
| `assumption_testing.md` | Systematically surface and stress-test every hidden assumption in a plan, argument, or output before acting on it |
| `hallucination_detection.md` | A self-auditing framework for identifying specific claims in AI output that are likely fabricated, misremembered, or confidently wrong |
| `blind_spot_analysis.md` | Identify what a plan, analysis, or thinker is systematically not seeing — the categories of risk or perspective that are structurally absent |
| `adversarial_review.md` | A structured critique loop that assigns the role of strongest possible critic to find what internal reviewers missed |
| `pre_mortem.md` | Before a project starts, imagine it has already failed — then reason backward through the specific causes of failure |
| `devils_advocate.md` | Assign a structured dissenting role to ensure prevailing consensus gets challenged — especially when challenge is otherwise socially costly |

### /problem_decomposition

| Module | Description |
|---|---|
| `issue_tree.md` | Break a complex problem into a mutually exclusive, collectively exhaustive (MECE) hierarchy of sub-issues to isolate root causes |
| `constraint_mapping.md` | Identify, categorize, and prioritize every constraint on a problem — distinguishing hard constraints from soft ones and finding the binding constraint |
| `root_cause_analysis.md` | Trace a problem backward through its causal chain to find the underlying root cause, not just the proximate cause or symptom |
| `scope_decomposition.md` | Break a large, ambiguous scope into clearly bounded, sequenced, and sized work units that can be independently estimated and executed |
| `jobs_to_be_done.md` | Reframe a product or strategy problem in terms of the job the user is hiring it to do — not its features, category, or attributes |

### /mental_models

| Module | Description |
|---|---|
| `map_vs_territory.md` | Distinguish between your model of reality and reality itself — and interrogate when the map has stopped matching the territory |
| `opportunity_cost.md` | Make every decision's implicit trade-off explicit by surfacing what you are giving up by choosing a given path |
| `hanlon_razor.md` | Before attributing a bad outcome to malice, systematically test whether incompetence, miscommunication, or misaligned incentives explain it |
| `occams_razor.md` | Prefer the simplest explanation that fits the evidence — and test whether added complexity is justified before accepting it |
| `chesterton_fence.md` | Before removing something whose purpose you don't understand, first reconstruct why it exists — the answer is often non-obvious and load-bearing |
| `sunk_cost.md` | Past investments are irrecoverable — decisions should evaluate only the forward marginal value, not the cost already paid |
| `base_rate_neglect.md` | Anchor judgments in the reference class first — specific case information should adjust the base rate, not replace it |
| `signal_vs_noise.md` | Before explaining why a metric moved, first establish that it moved beyond what random variation would produce |

### /workflows

| Module | Description |
|---|---|
| `deep_analysis_workflow.md` | A multi-stage cognitive workflow combining problem decomposition, systems thinking, assumption testing, and adversarial review |
| `decision_sprint.md` | A rapid, structured decision-making process for making a high-quality decision under time pressure in one focused session |
| `strategic_review_workflow.md` | A periodic strategic review process combining competitive analysis, second-order effects mapping, and strategic recommendation generation |

### /examples

| Module | Description |
|---|---|
| `startup_strategy.md` | End-to-end reasoning walkthrough for evaluating a new startup concept using multiple MindForge modules |
| `product_decision.md` | Applying decision models and critique loops to a real product prioritization scenario |
| `research_analysis.md` | Using researcher mode and hallucination detection to analyze a complex topic with reliability |
| `technical_architecture.md` | Applying systems thinking and constraint mapping to a software architecture decision |
| `self_critique.md` | Using assumption testing, blind spot analysis, and adversarial review on your own work |
| `personal_decision.md` | Using regret minimization and two-way doors to work through a major personal or career decision |
| `team_conflict.md` | Applying steelmanning and dialectical thinking to resolve a team disagreement productively |
| `hiring_decision.md` | Using base rate neglect and probabilistic reasoning to reduce bias in candidate evaluation |

---

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). New modules, new frameworks, new critique loops — all welcome.

---

## License

MIT

---

## Philosophy

MindForge is built on three tenets derived from its core design philosophy:

**1. Cognition over prompting.**
The bottleneck in AI output quality is rarely the model — it's the thinking structure given to the model. MindForge invests in cognitive architecture, not prompt tricks.

**2. Reasoning over verbosity.**
A longer output is not a better output. MindForge modules are designed to produce structured, high-signal reasoning — not fluent text that sounds thorough while saying little.

**3. Systems over snippets.**
One-off prompts solve one-off problems. MindForge builds reusable reasoning infrastructure: modular, composable, and designed to be combined into workflows that compound in value over time.
