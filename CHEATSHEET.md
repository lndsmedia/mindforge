# MindForge Cheatsheet

Quick reference for picking the right module when you know roughly what you need but want to scan-pick fast. For deeper explanation of each module, open the linked file. This is not a tutorial — see the README for project intro and individual module files for full prompts.

---

## By Cognitive Job

### "I need to think harder about a problem"

| Module | What it does |
|--------|--------------|
| [first_principles](frameworks/first_principles.md) | Strip a problem to verified truths and reason up |
| [systems_thinking](frameworks/systems_thinking.md) | Map feedback loops, delays, leverage points |
| [second_order_effects](frameworks/second_order_effects.md) | Trace consequences past the immediate |
| [dialectical_thinking](frameworks/dialectical_thinking.md) | Thesis → antithesis → synthesis |
| [issue_tree](problem_decomposition/issue_tree.md) | MECE breakdown of a problem |
| [root_cause_analysis](problem_decomposition/root_cause_analysis.md) | 5 Whys + causal tree |
| [constraint_mapping](problem_decomposition/constraint_mapping.md) | Hard/soft/assumed constraints; binding constraint |

### "I'm about to decide something"

| Module | What it does |
|--------|--------------|
| [two_way_doors](decision_models/two_way_doors.md) | Classify decisions by reversibility before deciding how much process to apply |
| [regret_minimization](decision_models/regret_minimization.md) | Project forward and minimize future regret on high-stakes irreversible decisions |
| [prioritization_engine](decision_models/prioritization_engine.md) | Multi-criteria scored ranking |
| [risk_analysis](decision_models/risk_analysis.md) | Probability × impact matrix with mitigation |
| [opportunity_assessment](decision_models/opportunity_assessment.md) | Asymmetry, timing, reversibility |
| [opportunity_cost](mental_models/opportunity_cost.md) | Evaluate against alternatives, not in isolation |
| [decision_sprint](workflows/decision_sprint.md) | Time-boxed rapid decision process |

### "I want to stress-test what I just produced"

| Module | What it does |
|--------|--------------|
| [assumption_testing](critique_loops/assumption_testing.md) | Surface and test every assumption |
| [adversarial_review](critique_loops/adversarial_review.md) | Strongest possible critique of an artifact |
| [blind_spot_analysis](critique_loops/blind_spot_analysis.md) | What is structurally absent from this analysis? |
| [pre_mortem](critique_loops/pre_mortem.md) | Imagine the project failed, work backward to causes |
| [hallucination_detection](critique_loops/hallucination_detection.md) | Identify specific claims likely fabricated |
| [devils_advocate](critique_loops/devils_advocate.md) | Structured assigned dissenting role |

### "I want to challenge what I'm assuming"

| Module | What it does |
|--------|--------------|
| [chesterton_fence](mental_models/chesterton_fence.md) | Don't remove what you don't understand the purpose of |
| [base_rate_neglect](mental_models/base_rate_neglect.md) | Anchor in reference-class priors before specific case info |
| [steelmanning](frameworks/steelmanning.md) | Build the strongest opposing argument before responding |
| [contrarian_mode](analysis_modes/contrarian_mode.md) | Sustained stance that questions the dominant frame |
| [inversion](frameworks/inversion.md) | Reason backward from failure |
| [map_vs_territory](mental_models/map_vs_territory.md) | Don't mistake the representation for the thing |
| [hanlon_razor](mental_models/hanlon_razor.md) | Don't assume malice when incompetence or system dysfunction fits |

### "I want to run a complete analysis"

| Module | What it does |
|--------|--------------|
| [deep_analysis_workflow](workflows/deep_analysis_workflow.md) | 6-stage multi-module heavy analysis |
| [strategic_review_workflow](workflows/strategic_review_workflow.md) | Periodic 6-stage strategic review |
| [decision_sprint](workflows/decision_sprint.md) | Time-boxed rapid decision process |

---

## By Time Available

### 5 minutes or less

| Module | Path |
|--------|------|
| [two_way_doors](decision_models/two_way_doors.md) | Quickly classify decision type |
| [occams_razor](mental_models/occams_razor.md) | Fast hypothesis pruning |
| [hanlon_razor](mental_models/hanlon_razor.md) | Fast intent interpretation |
| [sunk_cost](mental_models/sunk_cost.md) | Check if past investment is clouding judgment |
| [map_vs_territory](mental_models/map_vs_territory.md) | Quick model-vs-reality check |
| [chesterton_fence](mental_models/chesterton_fence.md) | Before changing something, pause and check |
| [signal_vs_noise](mental_models/signal_vs_noise.md) | Is this variation meaningful? |

### 30 minutes

| Module | Path |
|--------|------|
| [issue_tree](problem_decomposition/issue_tree.md) | Structure a messy problem |
| [root_cause_analysis](problem_decomposition/root_cause_analysis.md) | Drill to root causes |
| [pre_mortem](critique_loops/pre_mortem.md) | Project failure backward |
| [assumption_testing](critique_loops/assumption_testing.md) | Surface hidden assumptions |
| [risk_analysis](decision_models/risk_analysis.md) | Map probability × impact |
| [regret_minimization](decision_models/regret_minimization.md) | Frame a high-stakes decision |
| [contrarian_mode](analysis_modes/contrarian_mode.md) | Stress-test a plan |
| [steelmanning](frameworks/steelmanning.md) | Build the strongest counter-argument |
| [decision_sprint](workflows/decision_sprint.md) | Run a rapid decision process end-to-end |
| [opportunity_assessment](decision_models/opportunity_assessment.md) | Evaluate an opportunity quickly |
| [constraint_mapping](problem_decomposition/constraint_mapping.md) | Map what is actually binding |
| [jobs_to_be_done](problem_decomposition/jobs_to_be_done.md) | Clarify what users actually want |

### 2 hours or more

| Module | Path |
|--------|------|
| [deep_analysis_workflow](workflows/deep_analysis_workflow.md) | Full 6-stage multi-module analysis |
| [strategic_review_workflow](workflows/strategic_review_workflow.md) | Full strategic review |
| [systems_thinking](frameworks/systems_thinking.md) | Map a complex system thoroughly |
| [dialectical_thinking](frameworks/dialectical_thinking.md) | Full thesis → antithesis → synthesis |
| [startup_idea_scoring](decision_models/startup_idea_scoring.md) | Evaluate a startup across 6 dimensions |
| [scope_decomposition](problem_decomposition/scope_decomposition.md) | Full WBS, sizing, dependencies, phasing |
| [blind_spot_analysis](critique_loops/blind_spot_analysis.md) | Structural gaps in a body of work |
| [adversarial_review](critique_loops/adversarial_review.md) | Deep critique of an artifact |
| [probabilistic_reasoning](frameworks/probabilistic_reasoning.md) | Build calibrated likelihood models |

---

## By Domain

### Product decisions

| Module | Why |
|--------|-----|
| [jobs_to_be_done](problem_decomposition/jobs_to_be_done.md) | What job is the user actually hiring this for? |
| [two_way_doors](decision_models/two_way_doors.md) | How much process does this decision warrant? |
| [opportunity_assessment](decision_models/opportunity_assessment.md) | Is this worth pursuing? |
| [prioritization_engine](decision_models/prioritization_engine.md) | Rank competing options objectively |
| [pre_mortem](critique_loops/pre_mortem.md) | What kills this? |
| [operator_mode](analysis_modes/operator_mode.md) | Execution-focused lens |
| [examples/product_decision](examples/product_decision.md) | Worked example |

### Strategy

| Module | Why |
|--------|-----|
| [strategist_mode](analysis_modes/strategist_mode.md) | Long-horizon competitive lens |
| [systems_thinking](frameworks/systems_thinking.md) | Understand the system you're operating in |
| [second_order_effects](frameworks/second_order_effects.md) | Trace consequences past the obvious |
| [contrarian_mode](analysis_modes/contrarian_mode.md) | Challenge the dominant strategic frame |
| [strategic_review_workflow](workflows/strategic_review_workflow.md) | Structured periodic strategy review |
| [examples/startup_strategy](examples/startup_strategy.md) | Worked example |

### Research

| Module | Why |
|--------|-----|
| [researcher_mode](analysis_modes/researcher_mode.md) | Evidence-first, explicit-uncertainty lens |
| [hallucination_detection](critique_loops/hallucination_detection.md) | Flag likely fabricated claims |
| [base_rate_neglect](mental_models/base_rate_neglect.md) | Anchor in reference-class data |
| [signal_vs_noise](mental_models/signal_vs_noise.md) | Is variation meaningful? |
| [probabilistic_reasoning](frameworks/probabilistic_reasoning.md) | Calibrated likelihood modeling |
| [blind_spot_analysis](critique_loops/blind_spot_analysis.md) | What's structurally missing? |
| [examples/research_analysis](examples/research_analysis.md) | Worked example |

### Personal decisions

| Module | Why |
|--------|-----|
| [regret_minimization](decision_models/regret_minimization.md) | Minimize future regret on irreversible calls |
| [two_way_doors](decision_models/two_way_doors.md) | Is this actually irreversible? |
| [opportunity_cost](mental_models/opportunity_cost.md) | What are you giving up? |
| [sunk_cost](mental_models/sunk_cost.md) | Is past investment clouding judgment? |
| [inversion](frameworks/inversion.md) | Reason from what you want to avoid |
| [examples/personal_decision](examples/personal_decision.md) | Worked example |
| [examples/hiring_decision](examples/hiring_decision.md) | Worked example (hiring) |
| [examples/team_conflict](examples/team_conflict.md) | Worked example (interpersonal) |

### Reviewing AI-generated output

| Module | Why |
|--------|-----|
| [hallucination_detection](critique_loops/hallucination_detection.md) | Flag specific likely-fabricated claims |
| [assumption_testing](critique_loops/assumption_testing.md) | Surface hidden assumptions in the output |
| [blind_spot_analysis](critique_loops/blind_spot_analysis.md) | What did it structurally miss? |
| [adversarial_review](critique_loops/adversarial_review.md) | Strongest possible critique |
| [map_vs_territory](mental_models/map_vs_territory.md) | Is the model confusing representation for reality? |
| [examples/self_critique](examples/self_critique.md) | Worked example |

---

## Common Module Pairings

| Pairing | Why they go together | Example use case |
|---------|---------------------|-----------------|
| [issue_tree](problem_decomposition/issue_tree.md) + [root_cause_analysis](problem_decomposition/root_cause_analysis.md) | Structure the problem space first, then drill to causes within it | Diagnosing a product failure or organizational dysfunction |
| [two_way_doors](decision_models/two_way_doors.md) + [regret_minimization](decision_models/regret_minimization.md) | Classify reversibility first, then apply regret-framing only to the irreversible ones | Deciding whether to accept a job offer or pivot a company |
| [steelmanning](frameworks/steelmanning.md) + [adversarial_review](critique_loops/adversarial_review.md) | Build the strongest case for an idea, then tear it down from the outside | Evaluating a strategy before committing resources |
| [pre_mortem](critique_loops/pre_mortem.md) + [risk_analysis](decision_models/risk_analysis.md) | Imagination-first to surface risks, then scored matrix to prioritize them | Planning a product launch or major project |
| [contrarian_mode](analysis_modes/contrarian_mode.md) + [base_rate_neglect](mental_models/base_rate_neglect.md) | Question the frame, then anchor in what base rates actually say | Evaluating a startup pitch or market thesis |
| [systems_thinking](frameworks/systems_thinking.md) + [second_order_effects](frameworks/second_order_effects.md) | Map the system structure, then trace where effects propagate | Policy analysis, pricing changes, organizational restructuring |
| [jobs_to_be_done](problem_decomposition/jobs_to_be_done.md) + [opportunity_assessment](decision_models/opportunity_assessment.md) | Clarify the real demand, then evaluate whether the opportunity is worth pursuing | Deciding whether to build a new product feature |
| [researcher_mode](analysis_modes/researcher_mode.md) + [hallucination_detection](critique_loops/hallucination_detection.md) | Produce evidence-first analysis, then audit it for fabricated claims | Research memos, competitive landscapes, due diligence |
| [assumption_testing](critique_loops/assumption_testing.md) + [chesterton_fence](mental_models/chesterton_fence.md) | Surface what you're assuming, then check if any assumed-removable things exist for a hidden reason | Redesigning a system or process you inherited |
| [deep_analysis_workflow](workflows/deep_analysis_workflow.md) + [blind_spot_analysis](critique_loops/blind_spot_analysis.md) | Run the full analysis, then explicitly check what the workflow might have missed | High-stakes decisions where structural omissions are costly |

---

## All Modules — Alphabetical

| Module | Path |
|--------|------|
| adversarial_review | [critique_loops/adversarial_review.md](critique_loops/adversarial_review.md) |
| assumption_testing | [critique_loops/assumption_testing.md](critique_loops/assumption_testing.md) |
| base_rate_neglect | [mental_models/base_rate_neglect.md](mental_models/base_rate_neglect.md) |
| blind_spot_analysis | [critique_loops/blind_spot_analysis.md](critique_loops/blind_spot_analysis.md) |
| chesterton_fence | [mental_models/chesterton_fence.md](mental_models/chesterton_fence.md) |
| constraint_mapping | [problem_decomposition/constraint_mapping.md](problem_decomposition/constraint_mapping.md) |
| contrarian_mode | [analysis_modes/contrarian_mode.md](analysis_modes/contrarian_mode.md) |
| decision_sprint | [workflows/decision_sprint.md](workflows/decision_sprint.md) |
| deep_analysis_workflow | [workflows/deep_analysis_workflow.md](workflows/deep_analysis_workflow.md) |
| devils_advocate | [critique_loops/devils_advocate.md](critique_loops/devils_advocate.md) |
| dialectical_thinking | [frameworks/dialectical_thinking.md](frameworks/dialectical_thinking.md) |
| first_principles | [frameworks/first_principles.md](frameworks/first_principles.md) |
| hallucination_detection | [critique_loops/hallucination_detection.md](critique_loops/hallucination_detection.md) |
| hanlon_razor | [mental_models/hanlon_razor.md](mental_models/hanlon_razor.md) |
| hiring_decision (example) | [examples/hiring_decision.md](examples/hiring_decision.md) |
| investor_mode | [analysis_modes/investor_mode.md](analysis_modes/investor_mode.md) |
| inversion | [frameworks/inversion.md](frameworks/inversion.md) |
| issue_tree | [problem_decomposition/issue_tree.md](problem_decomposition/issue_tree.md) |
| jobs_to_be_done | [problem_decomposition/jobs_to_be_done.md](problem_decomposition/jobs_to_be_done.md) |
| map_vs_territory | [mental_models/map_vs_territory.md](mental_models/map_vs_territory.md) |
| occams_razor | [mental_models/occams_razor.md](mental_models/occams_razor.md) |
| operator_mode | [analysis_modes/operator_mode.md](analysis_modes/operator_mode.md) |
| opportunity_assessment | [decision_models/opportunity_assessment.md](decision_models/opportunity_assessment.md) |
| opportunity_cost | [mental_models/opportunity_cost.md](mental_models/opportunity_cost.md) |
| personal_decision (example) | [examples/personal_decision.md](examples/personal_decision.md) |
| pre_mortem | [critique_loops/pre_mortem.md](critique_loops/pre_mortem.md) |
| prioritization_engine | [decision_models/prioritization_engine.md](decision_models/prioritization_engine.md) |
| probabilistic_reasoning | [frameworks/probabilistic_reasoning.md](frameworks/probabilistic_reasoning.md) |
| product_decision (example) | [examples/product_decision.md](examples/product_decision.md) |
| red_team_mode | [analysis_modes/red_team_mode.md](analysis_modes/red_team_mode.md) |
| regret_minimization | [decision_models/regret_minimization.md](decision_models/regret_minimization.md) |
| research_analysis (example) | [examples/research_analysis.md](examples/research_analysis.md) |
| researcher_mode | [analysis_modes/researcher_mode.md](analysis_modes/researcher_mode.md) |
| risk_analysis | [decision_models/risk_analysis.md](decision_models/risk_analysis.md) |
| root_cause_analysis | [problem_decomposition/root_cause_analysis.md](problem_decomposition/root_cause_analysis.md) |
| scope_decomposition | [problem_decomposition/scope_decomposition.md](problem_decomposition/scope_decomposition.md) |
| second_order_effects | [frameworks/second_order_effects.md](frameworks/second_order_effects.md) |
| self_critique (example) | [examples/self_critique.md](examples/self_critique.md) |
| signal_vs_noise | [mental_models/signal_vs_noise.md](mental_models/signal_vs_noise.md) |
| startup_idea_scoring | [decision_models/startup_idea_scoring.md](decision_models/startup_idea_scoring.md) |
| startup_strategy (example) | [examples/startup_strategy.md](examples/startup_strategy.md) |
| steelmanning | [frameworks/steelmanning.md](frameworks/steelmanning.md) |
| strategic_review_workflow | [workflows/strategic_review_workflow.md](workflows/strategic_review_workflow.md) |
| strategist_mode | [analysis_modes/strategist_mode.md](analysis_modes/strategist_mode.md) |
| sunk_cost | [mental_models/sunk_cost.md](mental_models/sunk_cost.md) |
| systems_thinking | [frameworks/systems_thinking.md](frameworks/systems_thinking.md) |
| team_conflict (example) | [examples/team_conflict.md](examples/team_conflict.md) |
| technical_architecture (example) | [examples/technical_architecture.md](examples/technical_architecture.md) |
| two_way_doors | [decision_models/two_way_doors.md](decision_models/two_way_doors.md) |
