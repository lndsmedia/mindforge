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

## When Not to Use

- Before talking to actual users — scoring abstract ideas without customer signal is theater; run at least five discovery conversations first, then use this framework to synthesize what you learned
- When the idea is already in market with paying customers — at that stage, use `growth_model_review.md` or `unit_economics_audit.md`; this tool is a pre-commitment screen, not a retrospective grader
- When the goal is to generate ideas rather than evaluate them — use `idea_generation_sprint.md` or `market_gap_analysis.md` upstream
- When the founder has a deep emotional attachment and no genuine openness to a negative verdict — the framework requires honest scoring; if input will be rationalized, output will mislead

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

```text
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

## Input Variables

- **[DESCRIBE THE IDEA IN 2–4 SENTENCES]** — A plain-language description of the product or service: what it does, who it serves, and how it solves the problem. Avoid buzzwords or vision statements; write it as you would explain it to a skeptical friend. The more concrete the description, the more reliable the scoring.
- **[RELEVANT BACKGROUND, SKILLS, OR ACCESS THE FOUNDER HAS]** — Optional but strongly recommended. Include domain experience, industry relationships, proprietary data, lived experience with the problem, or technical skills directly relevant to execution. This field is the primary input for the Founder Fit dimension. Omitting it causes that dimension to default to a neutral or low score.

---

## Example Input

**Startup idea:** A B2B SaaS platform that automates compliance documentation for HIPAA and SOC 2 audits for companies under 100 employees. The tool ingests existing policies, maps gaps against current frameworks, and generates audit-ready evidence packages. It targets Series A startups that need to pass compliance reviews to close enterprise deals but cannot afford a full-time compliance team.

**Founder context:** Former compliance officer at a mid-size healthcare SaaS company with 8 years of HIPAA audit experience. Personally ran 12 audits and has relationships with three of the top five compliance consulting firms. Previously built and sold a workflow automation tool in the legal space.

---

## Example Output

**1. Problem Severity — Score: 8/10**
Reasoning: Compliance bottlenecks are routinely cited by Series A–B founders as one of the top three blockers to closing enterprise contracts. The pain is acute (deals delayed weeks to months), recurring (every new framework or audit cycle), and expensive when solved via consultants ($50K–$200K per engagement). It is a painkiller, not a vitamin.

**2. Market Size — Score: 7/10**
Reasoning: Approximately 30,000 US startups receive institutional funding annually; a meaningful subset face compliance requirements as a condition of enterprise sales. The SMB compliance software market is estimated at $4B+ TAM. SOM is more constrained — early traction would likely be 500–2,000 companies — but sufficient for initial unit economics. Not a winner-take-all market, but large enough for a $50M–$200M outcome.

**3. Founder Fit — Score: 9/10**
Reasoning: Domain expertise is exceptional: 8 years as a practitioner, 12 audits personally run, and existing relationships with distribution partners (consulting firms). Prior founding experience reduces execution risk. This is a strong "why them" story.

**4. Differentiation — Score: 6/10**
Reasoning: Competitors exist (Vanta, Drata, Secureframe) and are well-funded. The differentiation angle — smaller companies priced out of incumbents, plus speed via AI-generated evidence — is credible but not yet a proven moat. Network effects and proprietary compliance data could develop over time; they do not exist today.

**5. Timing — Score: 8/10**
Reasoning: Three forces converge: (1) LLM capabilities now make automated document generation feasible at low cost, (2) enterprise procurement teams are requiring compliance certifications from smaller vendors than ever before, and (3) incumbent tools are priced for mid-market ($1,500–$2,000/month), leaving early-stage startups underserved. Timing is favorable.

**6. Tractable Validation Path — Score: 8/10**
Reasoning: A manual-first concierge MVP is immediately viable: run one company through an audit using the founder's expertise and existing templates, charge $5K–$10K, and measure whether the generated artifacts actually pass review. No code required to validate the core assumption.

**Final score: 7.7/10**

**Verdict:** PURSUE WITH CAVEATS

**Key risk:** Vanta or a well-funded competitor drops pricing to capture the sub-100-employee segment before this company reaches defensible scale, commoditizing the core value proposition.

**Key question to answer before committing:** Can this product produce evidence packages that pass a real HIPAA or SOC 2 audit without material human review — and if so, what is the legal liability exposure when it gets something wrong?

---

## Quality Checklist

- [ ] The idea description is concrete enough that a knowledgeable third party could score it independently — if it requires the founder to explain what they "really meant," rewrite it
- [ ] The Founder Fit section includes specific evidence, not generic claims ("I'm passionate about this problem" is not founder fit)
- [ ] The Timing dimension answers "why now" with a specific change (technology, regulation, behavior shift), not just "the market is growing"
- [ ] The Key Risk names a plausible, specific failure mode — not a platitude ("execution is hard")
- [ ] The Tractable Validation Path proposes an experiment that would actually kill the idea if the core assumption is wrong — not a proxy metric that can be rationalized
- [ ] If the verdict is AVOID or VALIDATE FIRST, the Key Question has been answered or scheduled for answer before any additional resources are committed

---

## Limitations

- Scores reflect quality of analysis, not ground truth — a bad idea argued well still scores badly with honest input
- Timing is the hardest dimension to evaluate reliably
- Does not replace customer discovery — use as a pre-screen before talking to users

---

## Compatible Modules

- `opportunity_assessment.md` — Use when comparing this idea against other categories of opportunity (e.g., job offers, partnerships, acquisitions) rather than other startup ideas on the same rubric
- `risk_analysis.md` — Run after a PURSUE or PURSUE WITH CAVEATS verdict to map and mitigate the specific risks identified in this scoring
- `market_gap_analysis.md` — Use upstream when the founder has a domain but no specific idea yet; generates candidate ideas to feed into this scoring framework
- `prioritization_engine.md` — Use when scoring multiple startup ideas simultaneously and needing a ranked output across the full set rather than individual verdicts
