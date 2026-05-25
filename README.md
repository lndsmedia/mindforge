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

## Modules Index

### /frameworks

| Module | Description |
|---|---|
| `first_principles.md` | Strip a problem to its foundational truths and reason up from there, ignoring convention and assumption |
| `inversion.md` | Solve problems by reasoning backwards from failure — ask what would guarantee the worst outcome, then avoid it |
| `systems_thinking.md` | Analyze problems as interconnected systems, mapping feedback loops, delays, leverage points, and emergent behaviors |
| `probabilistic_reasoning.md` | Replace binary yes/no thinking with calibrated probability estimates, explicit uncertainty, and Bayesian updating |
| `second_order_effects.md` | Think past the obvious first-order consequence of a decision to uncover the downstream effects that actually determine outcomes |

### /decision_models

| Module | Description |
|---|---|
| `prioritization_engine.md` | A structured multi-criteria scoring system for ranking competing options by impact, effort, urgency, and strategic fit |
| `startup_idea_scoring.md` | A structured evaluation framework for assessing startup ideas across market, founder fit, differentiation, and execution feasibility |
| `risk_analysis.md` | Systematically identify, assess, and prioritize risks using a probability × impact matrix with mitigation planning |
| `opportunity_assessment.md` | Evaluate whether a potential opportunity is worth pursuing by analyzing signal strength, strategic alignment, asymmetry, and cost of inaction |

### /analysis_modes

| Module | Description |
|---|---|
| `strategist_mode.md` | Activate a long-horizon, competitive, systems-level thinking persona focused on positioning, moats, and compounding advantages |
| `operator_mode.md` | Activate an execution-focused, constraint-aware persona that translates plans into concrete next actions |
| `researcher_mode.md` | Activate a deep-inquiry, evidence-first persona that prioritizes accuracy, nuance, and the limits of current knowledge |
| `investor_mode.md` | Activate a financial, return-focused, risk-adjusted thinking persona that evaluates opportunities the way a seasoned investor would |
| `red_team_mode.md` | Activate an adversarial, assumption-challenging persona that attacks your plan the way the smartest, most motivated critic would |

### /critique_loops

| Module | Description |
|---|---|
| `assumption_testing.md` | Systematically surface and stress-test every hidden assumption in a plan, argument, or output before acting on it |
| `hallucination_detection.md` | A self-auditing framework for identifying specific claims in AI output that are likely fabricated, misremembered, or confidently wrong |
| `blind_spot_analysis.md` | Identify what a plan, analysis, or thinker is systematically not seeing — the categories of risk or perspective that are structurally absent |
| `adversarial_review.md` | A structured critique loop that assigns the role of strongest possible critic to find what internal reviewers missed |

### /problem_decomposition

| Module | Description |
|---|---|
| `issue_tree.md` | Break a complex problem into a mutually exclusive, collectively exhaustive (MECE) hierarchy of sub-issues to isolate root causes |
| `constraint_mapping.md` | Identify, categorize, and prioritize every constraint on a problem — distinguishing hard constraints from soft ones and finding the binding constraint |
| `root_cause_analysis.md` | Trace a problem backward through its causal chain to find the underlying root cause, not just the proximate cause or symptom |
| `scope_decomposition.md` | Break a large, ambiguous scope into clearly bounded, sequenced, and sized work units that can be independently estimated and executed |

### /mental_models

| Module | Description |
|---|---|
| `map_vs_territory.md` | Distinguish between your model of reality and reality itself — and interrogate when the map has stopped matching the territory |
| `opportunity_cost.md` | Make every decision's implicit trade-off explicit by surfacing what you are giving up by choosing a given path |
| `hanlon_razor.md` | Before attributing a bad outcome to malice, systematically test whether incompetence, miscommunication, or misaligned incentives explain it |
| `occams_razor.md` | Prefer the simplest explanation that fits the evidence — and test whether added complexity is justified before accepting it |

### /workflows

| Module | Description |
|---|---|
| `deep_analysis_workflow.md` | A multi-stage cognitive workflow combining problem decomposition, systems thinking, assumption testing, and adversarial review |
| `decision_sprint.md` | A rapid, structured decision-making process for making a high-quality decision under time pressure in one focused session |
| `strategic_review_workflow.md` | A periodic strategic review process combining competitive analysis, second-order effects mapping, and strategic recommendation generation |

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
