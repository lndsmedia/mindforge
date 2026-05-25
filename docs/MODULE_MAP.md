# MindForge Module Map

MindForge modules aren't isolated tools — they form a network of complementary cognitive tools. Each module was designed to solve a specific reasoning problem, but the real leverage comes from combining them. This document shows how modules relate structurally, which ones pair naturally, and how they compose into high-quality reasoning workflows.

---

## The Cognitive Stack

MindForge is organized in layers, each building on the one below it. Understanding the stack tells you which type of module to reach for first.

**Layer 1 — Mental Models** (foundational priors)
Before you frame a problem, your assumptions about how the world works are already shaping the answer. Mental models are the foundations: lenses like base rate neglect, sunk cost, and Chesterton's fence correct systematic errors in how humans (and AI systems) perceive situations. Apply these first, or they'll quietly distort everything above them.

**Layer 2 — Frameworks** (general-purpose reasoning architectures)
Frameworks impose structured thinking disciplines on a problem: first principles, inversion, systems thinking, probabilistic reasoning. They don't solve specific problems — they change how any problem gets approached. Use them when the default framing of a problem is the obstacle.

**Layer 3 — Problem Decomposition** (breaking apart complexity)
Once the framing is right, decomposition tools break the problem into tractable pieces. Issue trees, root cause analysis, jobs-to-be-done, and constraint mapping all answer the same underlying question: what exactly is this problem, and what are its parts?

**Layer 4 — Analysis Modes** (specialized lenses)
With the problem understood, analysis modes bring specialized perspectives: the strategist's long-horizon positioning view, the investor's return-focused skepticism, the researcher's epistemic caution, the red team's adversarial scrutiny. Each is a thinking persona optimized for a specific type of insight.

**Layer 5 — Decision Models** (structured decision-making)
Decision models convert analysis into a choice. Prioritization engines, opportunity assessments, regret minimization, and two-way doors all move from "what do I know?" to "what should I do?" — with explicit structure.

**Layer 6 — Critique Loops** (quality control)
Before acting, critique loops test the output. Assumption testing, blind spot analysis, pre-mortem, devil's advocate, adversarial review — these are quality gates. They catch what the analysis missed.

**Layer 7 — Workflows** (multi-module compositions)
Workflows assemble multiple modules into a complete reasoning session. They define sequencing, handoffs, and integration. The deep analysis workflow, decision sprint, and strategic review workflow are pre-built compositions for common high-stakes scenarios.

**Layer 8 — Examples** (demonstrations in context)
Examples show how modules combine in realistic situations — startup strategy, product decisions, hiring, personal choices. They are not templates; they are worked demonstrations.

---

## Module Relationship Diagram

The diagram below shows the structural relationships between module categories. Arrows mean "builds on" or "informs."

```mermaid
graph TD
    MM["Mental Models\n(base_rate_neglect, sunk_cost,\nchesterton_fence, map_vs_territory)"]
    FW["Frameworks\n(first_principles, inversion,\nsystems_thinking, steelmanning)"]
    PD["Problem Decomposition\n(issue_tree, root_cause_analysis,\njobs_to_be_done, constraint_mapping)"]
    AM["Analysis Modes\n(strategist_mode, red_team_mode,\nresearcher_mode, contrarian_mode)"]
    DM["Decision Models\n(prioritization_engine, two_way_doors,\nregret_minimization, opportunity_assessment)"]
    CL["Critique Loops\n(assumption_testing, pre_mortem,\ndevils_advocate, adversarial_review)"]
    WF["Workflows\n(decision_sprint, deep_analysis_workflow,\nstrategic_review_workflow)"]
    EX["Examples\n(startup_strategy, hiring_decision,\npersonal_decision, team_conflict)"]

    MM --> FW
    MM --> DM
    FW --> PD
    FW --> AM
    PD --> DM
    AM --> DM
    AM --> CL
    DM --> CL
    FW --> CL
    CL --> WF
    DM --> WF
    AM --> WF
    WF --> EX
```

---

## Common Composition Patterns

These are the most useful module sequences. Each addresses a recurring reasoning task. Use them as starting points and adapt to your specific context.

---

### Decide → Review Pattern

Use when: you've made a tentative decision and want to quality-check it before committing.

```mermaid
graph LR
    A["decision_models/\nprioritization_engine\nor opportunity_assessment"] --> B["critique_loops/\nassumption_testing"]
    B --> C["critique_loops/\npre_mortem"]
    C --> D["Adjust or\ncommit"]
```

The decision model produces a ranked output. Assumption testing finds the hidden dependencies. Pre-mortem stress-tests the forward scenario. Adjustment follows from what breaks.

---

### Diverge → Converge Pattern

Use when: you need to generate options before selecting among them.

```mermaid
graph LR
    A["frameworks/\ninversion"] --> C["frameworks/\nprobabilistic_reasoning"]
    B["analysis_modes/\ncontrarian_mode"] --> C
    C --> D["decision_models/\nprioritization_engine"]
    D --> E["decision_models/\nopportunity_assessment"]
```

Inversion generates options by inverting failure. Contrarian mode surfaces the suppressed alternative. Probabilistic reasoning calibrates confidence across options. Prioritization converges to a ranked recommendation.

---

### Strategic Loop

Use when: evaluating or building long-horizon strategy.

```mermaid
graph LR
    A["analysis_modes/\nstrategist_mode"] --> B["analysis_modes/\nred_team_mode"]
    B --> C["frameworks/\nsecond_order_effects"]
    C --> D["Revise strategy"]
    D --> E["analysis_modes/\noperator_mode"]
```

Strategist mode sets the direction. Red team attacks it. Second-order effects extends the time horizon. Operator mode converts the surviving strategy into execution plans.

---

### Research Pattern

Use when: producing analysis that will be relied on for important decisions.

```mermaid
graph LR
    A["analysis_modes/\nresearcher_mode"] --> B["critique_loops/\nhallucination_detection"]
    B --> C["frameworks/\nprobabilistic_reasoning"]
    C --> D["critique_loops/\nblind_spot_analysis"]
```

Researcher mode sets epistemic posture. Hallucination detection audits specific claims. Probabilistic reasoning quantifies uncertainty explicitly. Blind spot analysis checks for structural absences in the analysis.

---

### Self-Critique Pattern

Use when: reviewing your own work, plan, or output before it leaves your hands.

```mermaid
graph LR
    A["Your output\nor plan"] --> B["critique_loops/\nassumption_testing"]
    B --> C["critique_loops/\nblind_spot_analysis"]
    C --> D["critique_loops/\nadversarial_review"]
    D --> E["Revised output"]
```

Each loop catches a different failure mode: assumption testing finds what you treated as fact, blind spot analysis finds what category you omitted, adversarial review finds the arguments you'd face from a motivated critic.

---

### Long-Horizon Decision Pattern

Use when: making a high-stakes, hard-to-reverse personal or professional decision.

```mermaid
graph LR
    A["decision_models/\ntwo_way_doors"] --> B{"Reversible?"}
    B -->|"Yes — move fast"| C["decision_models/\nprioritization_engine"]
    B -->|"No — apply rigor"| D["decision_models/\nregret_minimization"]
    D --> E["critique_loops/\npre_mortem"]
    E --> F["mental_models/\nsunk_cost"]
```

Two-way doors is the entry gate: if the decision is reversible, skip to prioritization. If it's not, regret minimization sets the evaluation frame. Pre-mortem stress-tests the path forward. Sunk cost prevents past investments from distorting the decision.

---

## Compatibility Matrix

Strong module pairings — the combinations that most consistently produce better output than either module alone.

| Module | Pairs Well With | Why |
|---|---|---|
| `first_principles.md` | `inversion.md`, `assumption_testing.md`, `systems_thinking.md` | Strips assumptions → inversion stress-tests what remains → assumption testing formalizes the audit |
| `inversion.md` | `pre_mortem.md`, `risk_analysis.md`, `opportunity_assessment.md` | Failure-first thinking generates the raw material for risk analysis and pre-mortem scenarios |
| `systems_thinking.md` | `second_order_effects.md`, `root_cause_analysis.md`, `strategist_mode.md` | System maps expose feedback loops; second-order and root-cause tools navigate them |
| `probabilistic_reasoning.md` | `base_rate_neglect.md`, `researcher_mode.md`, `hallucination_detection.md` | Calibrated estimates require both base rates and verified inputs |
| `steelmanning.md` | `dialectical_thinking.md`, `devils_advocate.md`, `adversarial_review.md` | Strengthen the opposing argument before critiquing it — makes the critique more honest |
| `two_way_doors.md` | `regret_minimization.md`, `opportunity_assessment.md`, `pre_mortem.md` | Reversibility classification gates how much process is warranted |
| `regret_minimization.md` | `sunk_cost.md`, `opportunity_cost.md`, `two_way_doors.md` | Long-horizon decision framework requires clearing sunk cost and opportunity cost distortions first |
| `strategist_mode.md` | `red_team_mode.md`, `second_order_effects.md`, `operator_mode.md` | Strategy without adversarial review and execution grounding produces elegant but fragile plans |
| `red_team_mode.md` | `adversarial_review.md`, `pre_mortem.md`, `blind_spot_analysis.md` | Adversarial perspectives complement each other — each attacks from a slightly different angle |
| `researcher_mode.md` | `hallucination_detection.md`, `probabilistic_reasoning.md`, `assumption_testing.md` | Epistemic rigor requires auditing claims, quantifying uncertainty, and surfacing hidden assumptions |
| `pre_mortem.md` | `inversion.md`, `risk_analysis.md`, `assumption_testing.md` | Imagining failure is more effective when paired with systematic failure enumeration and risk scoring |
| `jobs_to_be_done.md` | `contrarian_mode.md`, `root_cause_analysis.md`, `opportunity_assessment.md` | Reframing the customer's job surfaces non-obvious opportunities; root cause explains why the current solution fails |
| `base_rate_neglect.md` | `probabilistic_reasoning.md`, `startup_idea_scoring.md`, `investor_mode.md` | Base rates anchor probability estimates; especially powerful in evaluation and investment contexts |
| `assumption_testing.md` | `blind_spot_analysis.md`, `adversarial_review.md`, `hallucination_detection.md` | The full critique suite — tests what's present, finds what's absent, audits for reliability |
| `prioritization_engine.md` | `opportunity_assessment.md`, `risk_analysis.md`, `constraint_mapping.md` | Scoring options requires understanding their upside, downside, and what limits execution |
