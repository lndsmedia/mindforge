# Example: Researching Whether AI Agents Will Replace Mid-Tier Knowledge Workers

A freelance policy analyst has been contracted to produce a 10-page brief on the question: "Will AI agents replace mid-tier knowledge workers within five years?" The client is a workforce development nonprofit that needs something rigorous — not punditry. The analyst has two weeks, a contested topic with aggressive priors on both sides, and a professional obligation to reach defensible conclusions rather than just rehearse the debate.

The core challenge: this topic has a hype layer so thick that evidence and assertion are nearly indistinguishable in popular discourse. Serious papers exist, but they get cited selectively. The analyst needs a process that doesn't just produce a smarter version of the same argument — it needs to map where evidence is actually strong versus where we're in speculation territory.

The modules below are run sequentially. Each builds on the last. Together they produce a brief the analyst can defend in front of people who actively want to poke holes in it.

---

## Modules Used

- **`analysis_modes/researcher_mode.md`** — sets the epistemic posture: accuracy over confidence, explicit uncertainty, no gap-filling with plausible-sounding content
- **`critique_loops/hallucination_detection.md`** — audits the research outputs for specific claims that may be fabricated or misremembered before they go into the brief
- **`frameworks/probabilistic_reasoning.md`** — forces explicit probability estimates on the central question and its sub-questions instead of vague hedging
- **`critique_loops/assumption_testing.md`** — surfaces the hidden assumptions baked into the "yes, replacement is coming" framing and the "no, it won't" framing
- **`critique_loops/adversarial_review.md`** — tests the draft brief against the strongest case a hostile critic could mount
- **`critique_loops/blind_spot_analysis.md`** — identifies structural absences in the analysis before the brief is finalized

---

## Walkthrough

### Stage 1: Researcher Mode — Establishing the Evidence Landscape

**Why now:** Before forming any view, the analyst needs a clean map of what is actually known. Starting with probabilistic reasoning or assumption-testing before establishing the evidence base means those later modules will anchor on the analyst's priors rather than on reality. Researcher Mode is the foundation.

**Prompt used:**

```text
You are operating in Researcher Mode.

Your role: rigorous, evidence-first analyst. You prioritize accuracy over confidence. You explicitly flag uncertainty. You distinguish between what is established, what is contested, and what is speculative. You never assert something confidently when the evidence is mixed.

Research question: Will AI agents materially displace mid-tier knowledge workers — defined as workers in roles requiring 4-year degrees, analytical or coordination tasks, and salaries between $50K–$120K — within five years (by 2030)?

Domain: labor economics, AI capabilities research, organizational sociology

Purpose: Empirical foundation for a 10-page policy brief for a workforce development nonprofit

Structure your output as follows:

1. Established Facts
   What do we know with high confidence about AI's current capabilities in knowledge work tasks and the historical precedent for labor displacement from technological change?

2. Contested or Uncertain Areas
   Where do labor economists, AI researchers, and organizational scholars genuinely disagree? What are the competing positions and their evidence bases?

3. Gaps and Unknowns
   What is genuinely unknown — not just contested, but where the data doesn't yet exist?

4. Limitations of This Analysis
   What would primary source research add that this synthesis cannot?

5. Summary
   What can be stated with confidence? What remains uncertain?

Use explicit confidence markers: [HIGH CONFIDENCE] [MEDIUM CONFIDENCE] [LOW CONFIDENCE / SPECULATIVE]

Do not fill gaps with plausible-sounding content. If you don't know, say so.
```

**AI Output (illustrative):**

> **Established Facts [HIGH CONFIDENCE]**
> AI systems — particularly large language models with tool-use capabilities — demonstrably automate specific subtasks that comprise portions of knowledge work: drafting, summarizing, classifying, extracting structured data from documents, and basic code generation. Benchmark performance on standardized tests (bar, medical licensing, GRE) has increased sharply since 2020. Historical labor economics literature (Acemoglu and Restrepo, 2019; Autor, 2015) establishes that task automation does not map cleanly onto job elimination — jobs are bundles of tasks, and automating some tasks often shifts composition rather than eliminates roles.
>
> **Contested Areas [MEDIUM CONFIDENCE]**
> The central dispute: whether current AI capabilities represent a qualitative threshold crossing that makes prior labor displacement patterns inapplicable. Goldman Sachs (2023) estimated 300M jobs globally exposed to automation equivalence; critics argued the methodology conflated "technically automatable" with "economically or organizationally likely to be automated." Academic disagreement between Daron Acemoglu's skepticism of productivity gains materializing and optimists (Brynjolfsson, Mitchell) centers on whether AI will prove more like previous general-purpose technologies or unlike them.
>
> **Gaps and Unknowns [LOW CONFIDENCE / SPECULATIVE]**
> We have essentially no longitudinal data on how organizations actually restructure roles in response to AI tool deployment (most firms are 2–3 years into serious adoption). Adoption rates in regulated industries, the speed of agentic AI deployment beyond copilot tools, and whether AI capability growth will plateau before or after crossing the threshold for autonomous knowledge-work execution are all genuinely unknown.
>
> **Limitations**
> This synthesis relies on training data through early 2025. The pace of AI deployment is high enough that organizational data from 2025–2026 would materially change some of these assessments. Direct access to firm-level hiring data would be required for claims about observed displacement.

**Takeaway:** The analyst now has a three-tier map: solid ground, contested terrain, and genuine unknowns. The brief needs to respect this map rather than flatten it. Notably, the key gap is organizational data — not AI capability data, which is where most commentary focuses.

---

### Stage 2: Hallucination Detection — Auditing the Research Layer

**Why now:** The Researcher Mode output references specific studies, statistics, and researcher names. Before these become foundations of the brief, the analyst needs to flag which claims carry real verification risk. In a high-stakes deliverable, a single fabricated statistic can sink credibility.

**Prompt used:**

```text
You are a hallucination detection engine. Audit the following AI output for claims that are likely to be fabricated, misremembered, or confidently wrong.

AI Output to audit:
[The Researcher Mode output above]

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
What percentage of claims in this output are HIGH or MEDIUM risk? Overall confidence rating.
```

**AI Output (illustrative):**

> **HIGH Risk claims requiring verification before use:**
> 1. "Goldman Sachs (2023) estimated 300M jobs globally exposed to automation equivalence" — Specific figure, specific institution, specific year. Goldman Sachs does publish economics research; this estimate circulated widely in 2023. However, the exact figure (300M vs. 300M roles vs. fraction of jobs) and the precise methodology characterization should be verified against the original paper. Source: Goldman Sachs Global Economics Research, March 2023 ("The Potentially Large Effects of AI on Economic Growth").
> 2. "Acemoglu and Restrepo, 2019" citation for the task-automation-doesn't-equal-job-elimination claim — Acemoglu and Restrepo have published extensively on automation and labor; 2019 is plausible for one of their papers. The specific claim attributed needs to be verified against their actual argument, which is more nuanced (they argue automation has slowed labor demand growth). Source: NBER Working Paper 24196 and related work.
>
> **MEDIUM Risk claims:**
> 3. Benchmark performance on bar and medical licensing exams has "increased sharply since 2020" — generally accurate direction, but specific dates and magnitude should be verified against primary benchmark reports.
>
> **Overall Assessment:** ~35% of specific claims are HIGH or MEDIUM risk. Do not use this output in the brief without verifying the Goldman Sachs figure and the Acemoglu/Restrepo characterization specifically.

**Takeaway:** Two claims need direct verification before they anchor arguments in the brief. The analyst has a specific verification checklist. This is far more efficient than reading everything from scratch.

---

### Stage 3: Probabilistic Reasoning — Forcing Explicit Estimates

**Why now:** The research phase has established the landscape but produced no conclusions. The brief needs to take a position — not as advocacy, but as a calibrated best estimate. Probabilistic reasoning forces that position to be explicit and defensible rather than hidden behind hedging language.

**Prompt used:**

```text
You are a probabilistic reasoning engine. You think in likelihoods, not certainties.

Claim or question to evaluate: AI agents will materially displace (reduce headcount by >15%) mid-tier knowledge workers in the US economy within five years (by 2030), defined as workers in analytical and coordination roles, 4-year degree typical, $50K-$120K salary band.

Step 1 — Base rate: What does the reference class of prior technological transitions (computing, offshoring, automation of routine cognitive work 1990–2020) suggest about the probability of >15% displacement in a 5-year window for a defined occupational class?

Step 2 — Prior probability before considering AI-specific evidence.

Step 3 — Evidence updating upward: What AI-specific evidence should increase this probability? Rate each piece.

Step 4 — Evidence updating downward: What evidence should decrease this probability? Rate each piece.

Step 5 — Updated probability estimate.

Step 6 — What would need to be true to push this above 70%? Below 20%?

Step 7 — Final assessment with key uncertainties and most likely reason the estimate is wrong.

Do not use phrases like "it depends" without quantifying the dependency. Commit to numbers.
```

**AI Output (illustrative):**

> **Base Rate:** The reference class is instructive and sobering. The computerization wave (1980–2000) produced significant task displacement but limited occupational elimination in knowledge work — most affected roles restructured rather than disappeared. Offshoring of analytical work (2000–2015) displaced specific roles (certain accounting, legal, data-entry functions) but at rates typically under 10% of affected occupational categories over any given five-year window, and often concentrated in specific sub-roles rather than broad occupational classes. Base rate for >15% headcount reduction in a defined 5-year window: approximately 10–15%.
>
> **Prior probability:** 15%
>
> **Upward updating evidence:**
> - Demonstrated task automation in white-collar work is happening faster than prior waves (+5%)
> - Agent frameworks (Operator, Devin-type systems) suggest qualitative shift from tool to delegation (+4%)
> - Early adoption data from law, financial analysis, and content roles shows genuine productivity gains at the margin (+3%)
>
> **Downward updating evidence:**
> - Organizational inertia, regulatory constraints, and liability structures in regulated industries slow deployment significantly (-6%)
> - "Technically automatable" consistently overestimates "economically adopted" by large margins historically (-5%)
> - Five years is a short organizational adoption cycle for structural headcount decisions (-4%)
>
> **Updated estimate:** 12%
>
> **To exceed 70%:** Would require agentic AI achieving reliable autonomous execution of multi-step knowledge tasks with minimal supervision AND large-scale organizational restructuring decisions happening within 3 years — both happening simultaneously. This is the scenario, not the base case.
>
> **To fall below 10%:** Would require AI capability growth plateauing before autonomous task execution or major regulatory intervention.
>
> **Final assessment:** "AI agents will materially displace mid-tier knowledge workers within 5 years — estimated probability: 12%. Key uncertainties: pace of agentic capability vs. deployment adoption cycle; organizational willingness to restructure vs. augment. The most likely reason this estimate is wrong: the 5-year window is the wrong unit of analysis — displacement may be real but arrives at year 7–10, not year 5."

**Takeaway:** A 12% probability estimate is the defensible central estimate. More importantly, the analysis surfaced that the five-year window is probably the wrong framing — a finding that will drive the brief's final argument. This isn't hedging; it's a specific, verifiable claim about why the question is mis-specified.

---

### Stage 4: Assumption Testing — Stress-Testing Both Sides

**Why now:** The analyst has a research foundation and a probability estimate. Before drafting, the hidden assumptions in both the "yes, replacement is coming" thesis and the counter-thesis need to be surfaced. These are the fault lines opponents will exploit.

**Prompt used:**

```text
You are an assumption testing engine. Your job is to find every assumption — stated and unstated — and evaluate each one.

Input to test: The following two competing analytical positions:

POSITION A (replacement thesis): AI agents will replace mid-tier knowledge workers within 5 years because AI capabilities are advancing rapidly, demonstrated task automation is real, and economic pressure on organizations to reduce headcount costs is strong.

POSITION B (augmentation thesis): AI agents will not replace but augment knowledge workers because organizational inertia is high, adoption cycles are long, and humans will be reallocated to higher-value tasks rather than displaced.

Step 1 — Explicit Assumptions in each position
Step 2 — Implicit Assumptions in each position
Step 3 — Meta-Assumptions shared by both
Step 4 — Stress Testing: for each, [VERIFIED] [PLAUSIBLE BUT UNVERIFIED] [QUESTIONABLE] [LIKELY WRONG]?
Step 5 — Vulnerability Report: top 3 most dangerous assumptions across both positions.
```

**AI Output (illustrative):**

> **Most dangerous shared assumption [QUESTIONABLE]:** Both positions assume "replacement" and "augmentation" are the relevant categories. Neither accounts for the scenario where AI enables a smaller number of more senior workers to do what previously required a mid-tier layer — not replacement of individuals, but elimination of entire organizational tiers, with workers redistributed, retired, or funneled into lower-paid roles. This isn't augmentation (workers stay and do more) or replacement (workers go). It's role-layer compression. Neither thesis has this in scope.
>
> **Dangerous assumption in Position A [LIKELY WRONG]:** "Economic pressure to reduce headcount costs is strong." This assumes firms will restructure headcount rather than use AI-enabled productivity to do more work with the same headcount. Historically, knowledge work firms have absorbed productivity gains into scope expansion rather than headcount reduction. This pattern is neither guaranteed nor refuted for the current wave.
>
> **Dangerous assumption in Position B [QUESTIONABLE]:** "Humans will be reallocated to higher-value tasks." This assumes higher-value tasks exist in sufficient quantity and that workers have the skills to perform them. If AI also raises the performance bar on higher-value tasks, the reallocation destination may not exist.

**Takeaway:** The most important finding: both the replacement and augmentation theses share a structural assumption that is probably wrong — they frame the outcome as a worker-level story, when the real dynamic may be organizational-tier compression. This reframing is the brief's central contribution.

---

### Stage 5: Adversarial Review — Pre-Testing the Draft Brief

**Why now:** At this point, the analyst has a clear thesis (the 5-year framing is wrong; the real dynamic is tier compression on a longer horizon) and evidence to support it. Before finalizing, it needs to be stress-tested by the strongest opponent.

**Prompt used:**

```text
You are an adversarial reviewer. You have been given the following artifact and asked to critique it as the sharpest, most motivated critic would. You are not being asked to be constructive — you are being asked to find every weakness, inconsistency, gap, and error.

Artifact to review:
DRAFT THESIS: The "AI agents will replace knowledge workers within 5 years" framing is wrong — not because displacement won't happen, but because (1) the 5-year window miscalibrates adoption cycles, (2) the replacement vs. augmentation binary misses the tier-compression dynamic, and (3) the probability of material displacement by 2030 is approximately 12% by historical base rates adjusted for current evidence, rising to 35–50% on a 10-year horizon.

Type of artifact: policy brief thesis

Adversarial review:
1. Internal Inconsistencies — where does this contradict itself?
2. Missing Evidence — what claims are made without support?
3. Logical Errors — where does the reasoning not hold?
4. Strongest Counterargument — steel-man the opposing position
5. Credibility Attacks — what would damage the author's credibility in review?
6. What a Competitor/Opponent Would Use Against You
7. The One Thing That Could Sink It

Severity rating: 1–10, plus single most likely cause of failure.
```

**AI Output (illustrative):**

> **Internal Inconsistency:** The brief simultaneously argues that displacement is unlikely by 2030 (12%) and that "tier-compression" is happening. If tier compression is real and material, why doesn't it register in the probability estimate? Either tier compression is a major displacement-equivalent mechanism (in which case 12% is too low) or it isn't (in which case it shouldn't be the brief's central framing). This tension needs explicit resolution.
>
> **Strongest Counterargument:** The most powerful opposing position is not "replacement is coming" — it's that the 10-year horizon argument is unfalsifiable reassurance. Every time technology doesn't produce promised disruption, analysts extend the timeline. The 10-year framing allows the brief to avoid taking a falsifiable position.
>
> **The One Thing That Could Sink It:** The brief lacks any primary data. It's entirely secondary analysis. A hostile reviewer from an industry or academic background can dismiss it as "a synthesis of contested literature without original contribution." This is a real vulnerability for a nonprofit-commissioned document that will face specialist scrutiny.
>
> **Severity:** 6/10. The thesis is defensible but the internal inconsistency between the 12% estimate and the tier-compression framing is a live issue that needs resolution before publication.

**Takeaway:** The brief has a genuine internal inconsistency that needs to be fixed. The adversarial review found it. The resolution: reframe tier-compression as a structural change in organizational design (not a direct displacement mechanism), which is consistent with the probability estimate but adds something the replacement/augmentation binary misses.

---

### Stage 6: Blind Spot Analysis — Final Completeness Check

**Why now:** The adversarial review found a logical issue (fixed). Now the analyst needs to check for structural absences — entire categories of consideration that the analysis has omitted, which won't show up as logical errors but will show up as "you didn't even consider X."

**Prompt used:**

```text
You are a blind spot analyst. Your job is not to evaluate the quality of this analysis — it is to find what is structurally absent from it.

Analysis or plan to evaluate:
A 10-page policy brief arguing that: (1) AI displacement of mid-tier knowledge workers by 2030 is unlikely (12% probability); (2) the more significant risk is organizational tier-compression on a 7–12 year horizon; (3) policy should focus on tier-compression dynamics rather than 5-year displacement scenarios.

Domain/context: labor policy, AI workforce impacts, workforce development

Audit for blind spots across:
1. Perspective Gaps — whose perspective is structurally absent?
2. Timeframe Gaps — what is only visible on a different horizon?
3. Domain Expertise Gaps — what would a specialist see that a generalist analyst would miss?
4. Assumption Gaps — what is being treated as fixed that isn't?
5. Incentive and Power Gaps — whose interests are unaccounted for?
```

**AI Output (illustrative):**

> **Perspective Gap (critical):** The analysis is entirely about aggregate labor market dynamics. It has no worker-level or community-level perspective. For a workforce development nonprofit, the policy-relevant question may not be "what happens to the mid-tier knowledge worker class on average" but "what happens to the 25% of that class who lack the skills or networks to navigate tier-compression." Average outcomes can be fine while distributional outcomes are severe. This perspective is absent.
>
> **Domain Gap (significant):** Organizational behavior and change management literature is entirely absent. The tier-compression argument rests on firms restructuring organizational hierarchies — but there is a substantial literature on why organizations resist exactly this kind of restructuring even when it would be economically rational. The brief's policy recommendations rest on an unstated assumption that organizational change happens more easily than the literature suggests.
>
> **Timeframe Gap:** The brief is calibrated for a 10-year horizon. It has no analysis of what happens in the transition period (years 3–7), which may be the most policy-relevant window for the nonprofit's programming decisions.

**Takeaway:** The brief needed two additions before it was ready: a distributional analysis of who within the mid-tier cohort is most at risk (for the nonprofit's actual audience) and a transition-period analysis for the 3–7 year window. Both are substantive contributions, not cosmetic changes.

---

## Synthesis

The brief's final framing, shaped by this process:

**The 5-year replacement question is the wrong unit of analysis — not because the threat isn't real, but because it miscalibrates both the timeline and the mechanism.**

Material AI-driven headcount displacement of mid-tier knowledge workers by 2030 has an estimated 12% probability based on historical adoption cycles, adjusted upward for demonstrated AI task capability but adjusted down for organizational inertia and the historically persistent gap between technical capability and economic adoption. The headline "AI will replace knowledge workers in 5 years" is almost certainly wrong.

What the data more plausibly supports is a slower structural shift: not replacement of workers by AI, but compression of organizational tiers that previously employed mid-tier workers as coordination and analysis layers between senior decision-makers and execution. This compression is already beginning in specific industries (legal, finance, professional services) and is more likely to manifest clearly at the 7–12 year horizon than the 5-year horizon. The probability of material tier-compression effects by 2033 is closer to 35–50%.

For a workforce development nonprofit, this reframing changes the policy prescription: not crisis preparation for a 2030 displacement wave, but proactive investment in the transition competencies that allow mid-tier workers to move up (into the senior roles that survive compression) rather than out. The at-risk cohort is not the mid-tier class on average — it is the bottom quartile of that class by skill adaptability and professional network depth, who face a structural disadvantage in an organizational design that reduces the number of mid-tier positions available.

The brief can be defended against both the "it's fine, nothing to worry about" crowd and the "AI apocalypse now" crowd, because it agrees with neither. Its probability estimates are explicit and falsifiable. Its timeline argument is grounded in base-rate reasoning, not optimism or pessimism.

---

## Key Takeaways

- **Researcher Mode before any other module.** Starting with opinion-forming modules before establishing the evidence base means those modules anchor on your priors, not on reality. The sequence matters.
- **Hallucination detection is not optional for external deliverables.** A single fabricated statistic in a policy brief can destroy the brief's credibility. Targeted verification is faster than reading everything from scratch.
- **Probabilistic reasoning often uncovers the wrong question.** The 12% estimate didn't just give a number — it revealed that the 5-year framing was probably the wrong unit of analysis. This is worth more than the estimate itself.
- **Assumption testing finds the hidden third option.** Both the replacement and augmentation theses shared an assumption (worker-level framing) that the adversarial review and assumption testing both eventually surfaced. Neither side is entirely wrong; both are pointing at the wrong level of analysis.
- **Adversarial review catches internal inconsistencies that friendly review misses.** The tension between the 12% estimate and the tier-compression framing was a real problem that needed resolution before the brief was publishable.
- **Blind spot analysis is essential for commissioned work.** The brief needed a distributional lens and a transition-period analysis that the analyst's generalist frame had entirely omitted — both of which were central to the client's actual use case.

---

## Adapt This Example

**If you're a consultant or analyst producing a research deliverable:**
The sequencing here — establish evidence landscape, audit for fabrications, force probability estimates, test assumptions, adversarial review, blind spot check — is a complete pre-publication workflow. The specific modules can be swapped; the sequencing logic (evidence before inference, inference before critique, critique before synthesis) is generically applicable.

**If you're working on a different contested question:**
The key insight is that contested topics reward explicit probability estimates more than hedged prose. "12% probability, rising to 35-50% on a 10-year horizon" is far more useful to a client than "it's complicated and depends on many factors." Use `probabilistic_reasoning.md` on any claim where you've been tempted to write "it depends."

**If your client has a specific policy or business purpose:**
The blind spot analysis revealed that the analysis was optimized for aggregate labor market dynamics, not for the nonprofit's actual decision problem (who to help, how, and when). Run `blind_spot_analysis.md` explicitly asking: "whose perspective is absent, and is that perspective central to the client's actual use case?"

**If you're building a two-sided analysis:**
Feed both sides into `assumption_testing.md` simultaneously. The most valuable output is usually the shared meta-assumptions — what both sides agree on implicitly that may be the most important thing to challenge.
