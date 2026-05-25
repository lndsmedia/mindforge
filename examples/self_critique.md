# Example: Self-Critique — Stress-Testing a Fundraising Memo

---

## Scenario

A founder used Claude to draft an 8-page seed fundraising memo targeting $3M at a $20M post-money valuation. The memo covers their AI-powered legal document review product, frames a compelling TAM story, and includes early customer traction. Two advisors — a former attorney and a friend who has built companies before — read it and called it "great" and "well-structured." The founder is two days away from sending it to a curated list of 14 seed investors.

The problem: both advisors like the founder personally, neither has seen a seed memo get torn apart in a real diligence conversation, and Claude — when asked to "review" the memo — produced reassuring edits without fundamentally challenging any of the underlying claims. The founder now wants to actually stress-test the document before it goes out, using the kinds of scrutiny a sharp investor would actually apply.

This is the meta-use case for MindForge: the AI helped draft it, the humans who reviewed it had social incentives not to challenge it, and now a structured critique loop chain is being used to find what both missed.

---

## The Memo Under Review

**Company:** Clausewire  
**One-liner:** AI-powered contract review for SMB legal teams and in-house counsel — reducing review time from 4 hours to 20 minutes.

**The pitch, as written in the memo:**

Clausewire is an AI-native contract review platform built for the 340,000 in-house counsel and SMB legal teams in the US who review commercial contracts but cannot afford BigLaw rates. The product ingests any contract (NDA, MSA, SOW, lease) and produces a structured risk report in under 20 minutes, flagging non-standard clauses, liability exposure, and missing provisions against the customer's playbook.

**Traction:** $180K ARR from 12 paying customers. Average contract value: $15,000/year. The 12 customers were acquired over 14 months, 7 came from the founder's personal network, and 5 came from inbound after a Product Hunt launch that ranked #3 for the day. Net revenue retention: 94%. Two customers are law firms, 10 are in-house legal teams at companies between 50–500 employees.

**CAC:** The memo claims a blended CAC of $1,200. This is calculated as total sales and marketing spend ($14,400) divided by 12 customers. The $14,400 figure includes only the founder's out-of-pocket costs on a LinkedIn ads test ($2,400) and conference attendance ($12,000). The founder's time is not included.

**TAM:** The memo claims a $12B total addressable market, citing "the US legal technology market" as defined by a 2022 Grand View Research report. The memo does not distinguish between the total legal tech market and the specific segment Clausewire serves.

**Team:** Two founders. The CEO is a former corporate attorney who practiced M&A at a mid-size firm for 6 years. The CTO has 4 years of experience as a software engineer at a healthcare startup and 18 months of independent consulting. Neither has built or scaled a B2B SaaS company before.

**Previous round:** $180K from two angel investors (friends and family). The memo characterizes this as a "pre-seed round."

**The ask:** $3M at a $20M post-money valuation ($17M pre-money). Intended use: product development (40%), sales and marketing (35%), team expansion (25%).

**Narrative framing:** The memo invokes GPT-4, the "AI moment," and the obsolescence of legacy legal tech. It claims first-mover advantage in "AI-native contract intelligence." It closes with a projected path to $3M ARR within 18 months post-funding.

---

## Modules Used

- `critique_loops/assumption_testing.md` — surface and stress-test every assumption embedded in the traction, CAC, and TAM claims before they reach an investor who will do the same
- `critique_loops/hallucination_detection.md` — audit the memo for specific statistics, market claims, and figures that may have been fabricated or mischaracterized (by the AI drafter or by the founder)
- `critique_loops/blind_spot_analysis.md` — identify entire categories of risk and stakeholder perspective that are structurally absent from the memo
- `critique_loops/adversarial_review.md` — simulate the sharpest possible investor critique to find what will actually be challenged in a partner meeting
- `analysis_modes/investor_mode.md` — evaluate the business on the metrics a seed investor actually uses when deciding whether to fund
- `frameworks/inversion.md` — reason backwards from failure to identify what would guarantee this round doesn't close, then structure the revision around eliminating those conditions

---

## Walkthrough

### Stage 1 — Assumption Testing

**Module:** `critique_loops/assumption_testing.md`

**What it targets:** The memo is built on a stack of claims — about CAC, market size, traction quality, and growth trajectory — each of which rests on assumptions that were never explicitly stated. This pass makes those assumptions visible before they become investor objections.

**Prompt (filled in):**

```text
You are an assumption testing engine. Your job is to find every assumption — stated and unstated — and evaluate each one.

Input to test: Clausewire fundraising memo. Key claims: $180K ARR, 12 customers, blended CAC of $1,200 (calculated as $14,400 total spend / 12 customers), TAM of $12B citing the US legal technology market per a 2022 Grand View Research report, path to $3M ARR in 18 months post-funding, $3M raise at $20M post-money. The 12 customers: 7 from founder's personal network, 5 from inbound after Product Hunt. CAC calculation excludes founder time.

Step 1 — Explicit Assumptions: List all assumptions that are openly stated.
Step 2 — Implicit Assumptions: List all assumptions that are not stated but must be true for the claims to hold.
Step 3 — Meta-Assumptions: What beliefs about how the world works underlie this entire analysis?
Step 4 — Stress Testing: For each assumption, rate it [VERIFIED / PLAUSIBLE BUT UNVERIFIED / QUESTIONABLE / LIKELY WRONG] and describe what happens to the argument if it fails.
Step 5 — Vulnerability Report: Rank the top 3 most dangerous assumptions.
```

> **AI output — Assumption Testing:**
>
> **Explicit Assumptions**
> - The legal tech market is large enough to support a $20M valuation at seed
> - AI tools represent a structural shift in how contracts are reviewed
> - $1,200 CAC is achievable at scale
>
> **Implicit Assumptions (the dangerous layer)**
> - The 7 customers acquired via the founder's personal network are representative of the broader market and will convert at similar rates going forward. This is not stated and is almost certainly not true — network-sourced customers have fundamentally different sales dynamics than cold-market customers.
> - "Total sales and marketing spend" of $14,400 is a complete accounting of customer acquisition cost. It excludes the CEO's time, which if valued at a conservative $150/hour and allocated at even 10 hours/customer, adds $1,500 per customer — more than doubling the stated CAC.
> - The $12B TAM applies to Clausewire's specific product. It does not. The Grand View Research figure covers the entire US legal tech market including e-discovery, practice management, billing, and matter management — most of which Clausewire does not address.
> - 94% net revenue retention after 14 months with 12 customers is statistically meaningful. With a sample this small, one customer's annual renewal decision shifts NRR by ~8 percentage points.
> - The $3M ARR in 18 months target is achievable with the proposed team and budget. This requires adding roughly $2.82M in ARR — approximately 188 new customers at the current ACV, or ~10.4 new customers per month, starting from a base where the team has closed 12 customers in 14 months total.
>
> **Meta-Assumptions**
> - In-house legal teams at SMBs have budget authority for new software purchases and do not require lengthy procurement cycles
> - The legal profession's resistance to technology adoption (historically documented) has been overcome by the current AI moment
> - Clausewire's advantage is durable: that the "AI-native" framing represents a real moat and not just a temporary positioning advantage before Harvey, Ironclad, or a well-funded competitor replicates the core feature set
>
> **Vulnerability Report — Top 3**
>
> 1. **CAC is understated by 2–3x.** If founder time is included at even a conservative rate, true CAC is $2,700–$4,500 per customer. At that level, the unit economics math is entirely different, and the "35% of raise to sales and marketing" allocation looks insufficient to hit the ARR target. A sophisticated investor will reconstruct this in five minutes.
>
> 2. **Network customers are not a repeatable acquisition channel.** Seven of twelve customers came from the founder's personal network. The memo implies these validate product-market fit, but they validate that the founder knows people who will try things. That is not the same as a scalable go-to-market motion. The cold-market proof (5 customers from Product Hunt) is the more important signal, and the memo buries it.
>
> 3. **The 18-month ARR target requires a 16x acceleration in sales velocity.** Current pace: 0.86 new customers/month. Required pace to hit $3M ARR: ~10.4 new customers/month. The memo does not explain what changes structurally to enable this. Assuming the raise alone unlocks this growth is a meta-assumption that most investors will not share.

**What the founder learns:** The memo is presenting a math-friendly version of CAC and a market-size figure that will not survive a single investor question. Both need to be rebuilt with honest accounting before the memo goes out — not because investors won't find it, but because they will find it, and being caught presenting a known-misleading calculation is worse than presenting an honest but challenging number.

---

### Stage 2 — Hallucination Detection

**Module:** `critique_loops/hallucination_detection.md`

**What it targets:** The memo was drafted with AI assistance. AI-drafted documents regularly contain statistics that sound authoritative and are either fabricated, misattributed, or mischaracterized. This pass treats the memo's specific claims — market figures, retention benchmarks, product timing language — as a set of verifiable claims that need to be flagged before they land in front of someone who will Google them.

**Prompt (filled in):**

```text
You are a hallucination detection engine. Audit the following AI-assisted document for claims that are likely to be fabricated, misremembered, or confidently wrong.

Document: Clausewire fundraising memo. Contains the following specific claims:
- "340,000 in-house counsel and SMB legal teams in the US"
- "$12B total addressable market" citing a 2022 Grand View Research report on the US legal technology market
- "AI-powered contract review reducing review time from 4 hours to 20 minutes"
- "First-mover advantage in AI-native contract intelligence"
- "GPT-4 enables a structural shift in contract review quality"
- "94% net revenue retention"
- "$15,000 average contract value"
- "#3 on Product Hunt" launch ranking

Audit process: Extract all specific verifiable claims, score hallucination risk [LOW / MEDIUM / HIGH], and produce a priority verification list.
```

> **AI output — Hallucination Detection:**
>
> **Claim Extraction and Risk Scoring**
>
> | Claim | Risk |
> |---|---|
> | "340,000 in-house counsel and SMB legal teams in the US" | HIGH — very specific figure. The Bureau of Labor Statistics tracks licensed attorneys (~813,000 total in the US as of 2022) but does not break out "in-house counsel at SMBs" as a category. This number may be an AI-synthesized estimate, a misattributed figure from a legal staffing report, or simply fabricated. |
> | "$12B TAM citing 2022 Grand View Research" | HIGH — the Grand View Research report on legal technology is real, but the $12B figure represents the total US legal tech market across all segments, not the contract review sub-segment. This is a material mischaracterization that a legally-sophisticated investor will catch. |
> | "4 hours to 20 minutes" review time improvement | MEDIUM — plausible as an internal benchmark but likely derived from the founders' own testing, not an independent study. Presenting it as a general claim implies broader validation that does not exist. |
> | "First-mover advantage in AI-native contract intelligence" | HIGH — Harvey raised $100M by early 2024. Ironclad, Spellbook, ContractPodAi, and Lexion all have AI-native contract features. The "first-mover" claim is demonstrably false as stated and will damage credibility instantly if the investor has done any sector research. |
> | "94% net revenue retention" | MEDIUM — the calculation is real but the sample (12 customers, 14 months) is too small to be statistically reliable. Presenting it without the caveat that it is based on n=12 is misleading framing. |
> | "#3 on Product Hunt" | LOW — this is a specific, verifiable, and almost certainly accurate claim. Low risk. |
>
> **Priority Verification List**
>
> 1. **"340,000 in-house counsel and SMB legal teams"** — Verify against BLS Occupational Outlook data and ACC (Association of Corporate Counsel) membership reports. If the number cannot be sourced, remove it or replace with a properly sourced proxy.
>
> 2. **"First-mover advantage in AI-native contract intelligence"** — This claim should be removed entirely. It is not defensible. Replace with a specific differentiation claim (e.g., "purpose-built for SMB legal teams, not BigLaw" or "the only product with X feature for Y workflow").
>
> 3. **$12B TAM characterization** — The memo needs to distinguish total legal tech market (the $12B figure) from Clausewire's serviceable addressable market in contract review, which is a fraction of that. A serviceable market analysis is more credible to sophisticated investors than a large, borrowed TAM number.
>
> **Overall Assessment:** MEDIUM confidence. The memo contains at least one claim that is likely factually incorrect as stated (first-mover), one figure that is likely mischaracterized in material ways (TAM), and one sourcing problem that needs resolution (340K figure). Do not send without correcting these.

**What the founder learns:** The "first-mover" claim alone could end a meeting early. If the investor has done any sector prep, they will have Harvey, Spellbook, and Ironclad in their notes. Being corrected on a competitive landscape fact signals that you haven't done your homework, and that signal contaminates how they evaluate every other claim. The TAM framing is a separate but equally serious problem: using a $12B figure that includes e-discovery and legal billing software is a known inflate-the-number trick that investors see constantly and discount aggressively.

---

### Stage 3 — Blind Spot Analysis

**Module:** `critique_loops/blind_spot_analysis.md`

**What it targets:** The assumption testing pass found problems with the memo's existing claims. This pass looks for entire categories of consideration that are not in the memo at all — not wrong claims, but absent ones. What perspectives, stakeholder concerns, timeframe risks, and structural vulnerabilities is the memo simply not addressing?

**Prompt (filled in):**

```text
You are a blind spot analyst. Your job is not to evaluate the quality of this analysis — it is to find what is structurally absent from it.

Analysis: Clausewire fundraising memo. The memo covers: product description, traction ($180K ARR, 12 customers), CAC ($1,200 blended), TAM ($12B), team (former attorney CEO, engineer CTO), and a $3M raise at $20M post-money. The memo is intended for seed investors. 

Domain/context: B2B SaaS, legal technology, AI-assisted contract review, SMB and in-house legal teams.

Audit for blind spots across: Perspective Gaps, Timeframe Gaps, Domain Expertise Gaps, Assumption Gaps, Incentive and Power Gaps.
```

> **AI output — Blind Spot Analysis:**
>
> **1. Perspective Gaps**
>
> - **The buyer who did not buy.** The memo describes 12 customers who said yes. It contains no analysis of who said no and why. For every customer acquired, how many prospects evaluated the product and declined? The conversion rate from demo to paid is entirely absent, which means the 12 customers may represent a 3% close rate on 400 demos — or a 60% close rate on 20 demos. These are radically different businesses.
>
> - **The attorney who won't use it.** The legal profession has specific liability concerns about AI-generated legal analysis. Attorneys who recommend a contract is clean based on an AI tool and turn out to be wrong face bar complaints and malpractice exposure. The memo does not address how Clausewire positions the product as decision support (not legal advice), whether customers sign terms that disclaim reliance, or whether customers' general counsels have raised this concern. This is not a minor UX issue — it is a structural adoption barrier that investors with legal sector knowledge will probe.
>
> - **The enterprise buyer who's a future customer.** The memo targets SMBs but has only one reference to enterprise. If the company's eventual path to scale is enterprise (larger ACVs, longer retention), the current product and positioning may be optimized for the wrong customer.
>
> **2. Timeframe Gaps**
>
> - **What happens in 24 months when OpenAI or a legal tech incumbent ships a direct competitor?** The memo is silent on competitive durability. This is a 12-month blind spot: every claim in the memo assumes the current competitive landscape holds long enough to matter.
>
> - **What does the 18-month burn look like month by month?** The memo states $3M will last through the target ARR milestone, but there is no burn model shown. Investors will model this themselves. The absence signals the founders haven't modeled it carefully.
>
> **3. Domain Expertise Gaps**
>
> - **Legal liability architecture.** Who owns the risk when the product misses a material clause? The memo does not describe whether errors-and-omissions coverage, liability disclaimers, or contractual indemnification caps are in place. A legal-sector investor will ask this immediately.
>
> - **Data privacy and client confidentiality.** Contracts sent to Clausewire contain attorney-client privileged information. The memo does not address whether customers are violating privilege by uploading to a third-party AI system, what Clausewire's data handling architecture is, or whether the product is designed around enterprise data segregation. This is a critical adoption barrier that is entirely absent.
>
> **4. Incentive and Power Gaps**
>
> - **The company's existing angel investors and their influence.** $180K raised from "friends and family" characterized as a pre-seed round. What are the terms? Are there information rights, pro-rata rights, or anti-dilution provisions that will affect the current round's terms or the company's negotiating position? Sophisticated investors will ask.
>
> - **Customer concentration risk.** With 12 customers and two of them as law firms (a different segment than the core 10 in-house teams), a single enterprise customer churning could shift reported NRR from 94% to below 80%. The memo treats traction metrics as stable, but they are highly sensitive to individual customer decisions at this stage.

**What the founder learns:** The two largest blind spots are both binary risks that sophisticated investors will probe directly: legal liability architecture (what happens when the AI is wrong) and attorney-client privilege (are customers already violating confidentiality norms by using the product). Neither is mentioned anywhere in the memo. If the founder walks into a meeting with a legal-sector partner and cannot answer these questions, the meeting is over regardless of how strong the rest of the deck is.

---

### Stage 4 — Investor Mode

**Module:** `analysis_modes/investor_mode.md`

**What it targets:** Each previous pass has found specific technical problems. This pass steps back and evaluates the whole — does this company, as described, meet the criteria a seed investor uses to make a funding decision? This is the outside-in view that the founder has been too close to see.

**Prompt (filled in):**

```text
You are operating in Investor Mode.

Your role: skeptical, return-focused financial analyst. You evaluate opportunities on risk-adjusted return. You have seen many seed pitches. You ask hard questions.

Opportunity: Clausewire — AI contract review for SMB legal teams and in-house counsel.
Available information: $180K ARR, 12 customers (7 network-sourced, 5 inbound), 14 months of revenue, blended CAC ~$1,200 (excludes founder time), ACV $15,000, 94% NRR (n=12), 2-person founding team (attorney CEO, engineer CTO, no prior SaaS scaling experience), $180K raised from angels at undisclosed pre-seed terms, raising $3M at $20M post-money, projecting $3M ARR in 18 months.

Evaluate across: Business Model Analysis, Moat Assessment, Market Analysis, Risk Assessment, Return Analysis, The Question I'd Ask the Founder.

Verdict: [STRONG INTEREST / INTERESTED WITH CONDITIONS / PASS / STRONG PASS]
```

> **AI output — Investor Mode:**
>
> **Business Model Analysis**
>
> The core unit is clear: $15K/year SaaS subscription for contract review automation. At that ACV, the model needs roughly 200 customers to hit $3M ARR. That is achievable for a capital-efficient sales motion — if the unit economics are real. The stated CAC of $1,200 would produce a CAC payback of under 1 month, which is exceptional. But as noted elsewhere, this figure excludes founder time. True CAC is likely $3,000–$6,000 when correctly accounted, which shifts payback to 2–5 months — still good, but not exceptional.
>
> The path to $3M ARR requires adding approximately 188 net new customers. At current 14-month pace, the company has added 0.86 customers/month. The raise is expected to accelerate this by 12x. There is no explanation in the materials of what changes in the go-to-market motion to produce that acceleration.
>
> **Moat Assessment: WEAK**
>
> AI-native contract review is not a proprietary technology advantage. The core LLM capability (GPT-4, Claude, Gemini) is available to any competitor. The only durable moats in this space are: (1) proprietary training data from customer playbooks and review histories, (2) deep workflow integrations that create switching costs, and (3) brand trust in a liability-sensitive profession. The memo does not describe any of these. The product is currently a wrapper with a good UX and a credible founder. That is a 12–18 month lead, not a moat.
>
> **Market Analysis**
>
> The $12B TAM is the total US legal tech market. A more honest SAM for AI contract review for SMBs is probably in the $800M–$1.5B range, depending on methodology. That is still sufficient for a venture-scale outcome at seed. The problem is that the memo presents the inflated number, which signals either unsophisticated market analysis or deliberate obfuscation.
>
> **Risk Assessment — Top 3**
>
> 1. Go-to-market execution risk. The company has no proven channel beyond the founder's network and one Product Hunt launch. The raise is primarily betting on a sales and marketing capability the company has never demonstrated.
>
> 2. Competitive entrenchment risk. Harvey, Spellbook, and others have significantly more capital and are expanding down-market. The window during which Clausewire can establish a defensible SMB position is 12–18 months. The current team has no experience running a race against well-funded competitors.
>
> 3. Regulatory and liability risk. The legal profession is regulated. An AI tool that helps attorneys make decisions about contracts sits close to the line of unauthorized practice of law in several jurisdictions. This is not addressed anywhere in the materials.
>
> **The Question I'd Ask the Founder**
>
> "Of your 12 customers, how many renewed at their first renewal date, and what did the customers who evaluated but didn't buy tell you when they passed?"
>
> **Verdict: INTERESTED WITH CONDITIONS**
>
> The market is real, the founder has domain expertise that is genuinely valuable (6 years as an M&A attorney is a strong signal for building in this space), and the early traction is non-trivial. But the memo, as written, will not survive a serious partner meeting. The CAC math is misleading, the competitive positioning is false, the TAM is borrowed, and the growth model is not credibly supported. If the founder rewrites with honest numbers and a specific go-to-market thesis, this is a fundable company. As written, it looks like every other AI wrapper pitch.

**What the founder learns:** The investor mode output identifies the conditional: this company might be fundable, but this memo will not get it funded. The memo is doing the opposite of its job — it's making a potentially credible story look unsophisticated by borrowing market numbers, inflating CAC metrics, and making claims that get disproven on the first Google search. The product and founder experience are the genuine strengths. The memo is burying them under defensible-sounding but actually-fragile numbers.

---

### Stage 5 — Adversarial Review

**Module:** `critique_loops/adversarial_review.md`

**What it targets:** The previous stages found specific technical problems. This stage simulates the actual experience of the memo being read by a motivated skeptic — an investor who is looking for reasons not to fund, who will weaponize every weakness, and who will not be polite about it.

**Prompt (filled in):**

```text
You are an adversarial reviewer. You have been given the following pitch memo and asked to critique it as the sharpest, most motivated critic would.

Artifact: Clausewire fundraising memo — AI contract review SaaS, $180K ARR, 12 customers, $3M raise at $20M post-money.
Type of artifact: PITCH

Adversarial review:
1. Internal Inconsistencies
2. Missing Evidence
3. Logical Errors
4. Strongest Counterargument
5. Credibility Attacks
6. What a Competitor/Opponent Would Use Against You
7. The One Thing That Could Sink It

Severity rating: [1–10]
```

> **AI output — Adversarial Review:**
>
> **1. Internal Inconsistencies**
>
> The memo simultaneously claims a "first-mover advantage in AI-native contract intelligence" and acknowledges being "built for teams who cannot afford BigLaw rates." If Clausewire is first to market, why are they specifically carving out the segment that couldn't afford existing solutions? First-movers don't usually lead with affordability — that's a follower positioning. The two claims in combination suggest the founders know they are not first-movers but don't want to say so directly.
>
> The memo projects $3M ARR in 18 months using a team expanded by the raise. But 25% of the raise ($750K) is allocated to "team expansion" — which, at loaded software engineering salaries in major markets, is approximately 2–3 new hires. A 4-person company adding 188 customers in 18 months is an ambitious target that the budget does not obviously support.
>
> **2. Missing Evidence**
>
> - There are no customer quotes in the memo. For a legal product where credibility and trust are the primary purchase drivers, the absence of any customer voice is notable.
> - There is no cohort analysis. 94% NRR sounds good, but without knowing when customers started and whether early cohorts are performing better or worse than recent ones, it's a single data point.
> - There is no competitive landscape analysis. In a market where Harvey has raised over $100M, the omission of any competitive framing looks like avoidance.
>
> **3. Logical Errors**
>
> "The $3M raise positions Clausewire to capture meaningful share of the $12B legal tech market." This does not follow. $3M in a $12B market does not produce meaningful share. The logic only holds if the $12B figure is disaggregated to a smaller, more targetable SAM — which the memo does not do.
>
> **4. Strongest Counterargument**
>
> The strongest case against funding Clausewire: this is a well-designed AI wrapper built by a smart attorney who knows the pain point personally. But the core product is built on commodity LLM APIs, the CAC is understated and will increase significantly when the founder's network is exhausted, the competitive moat is "UX and domain knowledge" in a market where Harvey has $100M to build UX and hire domain experts, and the team has never scaled a B2B SaaS company. The AI contract review space will be won by a company with either significant proprietary data or deep enterprise relationships — and Clausewire has neither.
>
> **5. Credibility Attacks**
>
> - The CAC figure excludes the most material cost input (founder time). Presenting $1,200 as the blended CAC is either an honest omission or a known-misleading figure. Either interpretation damages credibility.
> - The "first-mover" claim will be fact-checked by any investor who spends 5 minutes on the sector. Being caught on a basic factual claim in the first half of the memo taints every claim that follows.
>
> **6. What a Competitor Would Quote**
>
> "Clausewire claims first-mover advantage in AI-native contract intelligence. Harvey raised $100M in 2024."
>
> **7. The One Thing That Could Sink It**
>
> The CAC math. If an investor rebuilds the CAC calculation with founder time included — and any investor who has built a company will do this — the number moves from $1,200 to somewhere between $3,000 and $8,000 depending on how they value the CEO's time. At $8,000 CAC and $15,000 ACV, payback period is 7–8 months, the unit economics are marginal, and the growth capital requirements for the 18-month target are much larger than $3M implies. The entire financial model unravels from this one reconstruction.
>
> **Severity rating: 7/10**
>
> Exposed enough that a prepared investor will end the meeting on the CAC question or the "first-mover" claim. The underlying business may be real, but the memo is giving motivated critics too many entry points.

**What the founder learns:** The adversarial review identifies a second-order problem beyond the specific factual errors: the memo has multiple places where a sharp reader will wonder whether the founders are being deliberately misleading. That is a trust problem that survives memo revision — it can only be fixed by presenting the honest numbers proactively, not defensively. The strongest version of this pitch leads with the honest CAC (with a clear methodology), acknowledges the competitive landscape directly, and uses the founder's attorney background as a credibility anchor rather than letting numbers do work they cannot support.

---

### Stage 6 — Inversion

**Module:** `frameworks/inversion.md`

**What it targets:** All previous passes have been analytical. This pass reasons backwards from failure — what would guarantee this round does not close? — to identify the specific things the founder must avoid or change. Inversion turns the critique into an action list.

**Prompt (filled in):**

```text
You are an inversion reasoning engine.

Desired outcome: Successfully close a $3M seed round from credible investors at a $20M post-money valuation for Clausewire, an AI contract review SaaS.

Step 1 — Invert: what actions, decisions, or conditions would guarantee this round fails to close?

Step 2 — For each failure mode, rate Likelihood and Severity.

Step 3 — Identify the top 3 failure modes.

Step 4 — For each top failure mode, describe what a plan that specifically avoids this would look like.

Step 5 — Summary: "To close this round, the most important things to avoid are..."

Be honest. Do not soften failure modes. Maximum useful pessimism.
```

> **AI output — Inversion:**
>
> **Failure Mode Inventory**
>
> 1. Investor Googles "AI contract review" in the first meeting and finds Harvey's $100M round. Likelihood: HIGH. Severity: FATAL. Credibility is permanently damaged.
>
> 2. Investor reconstructs CAC with founder time and concludes you misrepresented your unit economics. Likelihood: HIGH. Severity: FATAL. No investor funds a founder they believe is cooking their metrics.
>
> 3. You cannot answer "what do the customers who evaluated but didn't buy tell you when they pass?" Likelihood: MEDIUM. Severity: HIGH. This is the most important question in early-stage sales and the answer is disproportionately informative about product-market fit.
>
> 4. The legal liability and attorney-client privilege questions surface in diligence and you have no answers prepared. Likelihood: HIGH for any investor with legal sector experience. Severity: HIGH. Signals the founders haven't thought through the core risk of their own product.
>
> 5. The $12B TAM claim collapses under basic questioning and the investor infers the team doesn't understand their market. Likelihood: HIGH. Severity: MEDIUM. TAM inflation is common; being caught in it is annoying but not fatal if you can immediately provide the honest number.
>
> 6. Customer concentration risk materializes: one of the 12 customers churns before the round closes. 94% NRR becomes 85% NRR, and the traction story changes materially. Likelihood: LOW. Severity: HIGH.
>
> 7. The 18-month ARR target is probed and the founders cannot model how they get from 0.86 customers/month to 10+ customers/month. Likelihood: HIGH. Severity: HIGH.
>
> **Top 3 Failure Modes**
>
> 1. Misrepresented CAC — HIGH likelihood, FATAL severity
> 2. "First-mover" claim destroyed on first meeting — HIGH / FATAL
> 3. No credible growth model for the 18-month target — HIGH / HIGH
>
> **Plans That Avoid These**
>
> 1. *Avoiding CAC misrepresentation:* Rebuild the CAC table with three numbers: (a) direct out-of-pocket spend only, (b) direct spend plus founder time at $X/hour, (c) fully-loaded including overhead allocation. Present all three proactively, explain the methodology, and note which figure you believe best represents the scalable acquisition cost and why. This is actually a stronger signal than a single "clean" number — it shows the founders understand their unit economics.
>
> 2. *Avoiding first-mover destruction:* Replace the "first-mover" claim with a specific differentiation statement: "We are the only contract review product purpose-built for in-house teams at companies under 500 employees, with templates calibrated to SMB-standard vendor contracts rather than enterprise agreements." This is defensible and differentiating without being falsifiable.
>
> 3. *Building a credible growth model:* The memo needs a channel-specific acquisition model: X customers via [channel] at Y CAC, X from content/SEO at Y CAC, X from channel partnerships with accounting firms or business law firms at Y CAC. Even rough numbers are better than a top-down ARR target. Show the 188 customer math broken out by channel.
>
> **Summary**
>
> To close this round, the most important things to avoid are: (1) presenting the $1,200 CAC figure without the methodology note, (2) using the "first-mover" claim in any form, and (3) entering any meeting without a channel-specific model that explains how 0.86 customers/month becomes 10+. These three issues will each independently prevent a close with a sophisticated investor. Any one of them could end a meeting. All three together make the round extremely unlikely.

**What the founder learns:** The inversion pass converts a list of problems into a clear pre-flight checklist. Before this memo goes anywhere, three things need to be fixed: the CAC methodology, the competitive framing, and the growth model. These are not cosmetic edits — they require actual analysis and a different memo structure. But they are specific, tractable, and completable in a few days.

---

## Synthesis

Before this critique chain, the founder had a memo that two advisors called "great." After it, they have a specific and prioritized understanding of why that memo would likely fail in a real investor meeting.

**What the founder now knows that they didn't before:**

The memo has two categories of problem: factual errors that damage credibility on first contact (the first-mover claim, the TAM characterization), and structural problems in the financial model that will collapse under any rigorous questioning (the CAC methodology, the growth rate assumption). The first category can be fixed in an afternoon. The second category requires the founders to actually do the analysis they haven't done yet.

The advisors who called the memo "great" were reviewing it as a piece of writing, not as a financial argument. It is, in fact, well-written. The problem is not the prose — it's the math underneath the prose.

**Concrete revision recommendations:**

1. **Remove the "first-mover" claim entirely.** Replace with a specific, defensible differentiation statement focused on the SMB in-house segment and the particular workflows the product serves.

2. **Rebuild the CAC table transparently.** Present direct spend, direct + founder time, and fully-loaded figures. Add a note on methodology. Let investors see the math, not just the conclusion.

3. **Replace the $12B TAM with a properly scoped SAM.** The correct figure is probably $800M–$1.5B for AI-assisted contract review for SMBs. That is still a large market. Use it.

4. **Separate network-sourced customers from cold-market customers in the traction section.** Present them as two distinct signals with different implications. The cold-market signal (5 customers from Product Hunt) is more important for demonstrating scalable demand — lead with what it says.

5. **Add a channel-specific growth model.** Break the 18-month target into specific customer acquisition channels with per-channel CAC assumptions. This does not need to be precise — it needs to be structured. An investor who sees a channel model, even a rough one, understands you have thought through execution. An investor who sees only an ARR target understands you haven't.

6. **Write a two-paragraph section on legal liability and data handling.** Answer the privilege question, describe the product's legal disclaimer architecture, and note whether E&O coverage is in place. Put it in an appendix if necessary. But it must exist somewhere in the materials.

7. **Add 2–3 customer quotes.** In a product where trust is the purchase driver, voice-of-customer is evidence, not decoration.

---

## Key Takeaways

- **Advisors who like you are not adversarial reviewers.** Personal relationships create social incentives to encourage rather than challenge. The people best positioned to find problems in your work are people who have no stake in making you feel good about it. Use this loop before sending anything important.

- **AI-drafted documents inherit AI hallucination risks.** When you use an AI to write something and then use AI to review it, you are in an echo chamber. The hallucination detection pass caught at least two claims — the 340K figure and the first-mover assertion — that were either fabricated or materially wrong. Always audit AI-drafted materials as if the AI was confidently making things up, because sometimes it was.

- **The most dangerous memo problems are not wrong claims, they are missing categories.** The blind spot analysis found attorney-client privilege and legal liability — two concerns that are structurally absent from the memo. These were not in the document to be wrong about. They simply were not there. No advisor reading the memo would have noticed their absence unless they were specifically looking for what was missing.

- **Compound critique finds more than any single pass.** Each module in this chain found problems the previous ones missed: assumption testing found the CAC math, hallucination detection found the first-mover claim, blind spot analysis found the privilege problem, investor mode found the growth model gap, adversarial review found the internal contradictions, and inversion converted them all into a prioritized action list. Running one pass would have caught one category of problem. Running six caught six different categories.

- **The honest version of the memo is stronger than the inflated version.** Transparent CAC with methodology, a properly scoped SAM, and a realistic growth model that shows channel thinking are more impressive to a sophisticated investor than a $12B TAM and a $1,200 CAC that don't survive scrutiny. The inflated version trades short-term impressiveness for long-term credibility destruction.

- **A severity-7 critique is not a rejection.** The adversarial review scored the memo 7/10 in terms of adversarial exposure — but also identified the business as potentially fundable with honest numbers. Stress-testing is not the same as concluding something is bad. It is the same as understanding, clearly and specifically, what needs to change before it is ready.

---

## Adapt This Example

The self-critique loop demonstrated here — assumption testing, hallucination detection, blind spot analysis, adversarial review, investor mode, and inversion — is not specific to fundraising memos. The same chain structure applies to any high-stakes artifact where you are too close to the work to see what is wrong with it.

**A blog post or technical article:** Run assumption testing on the central argument, hallucination detection on every cited statistic or referenced study, and adversarial review asking "what would the smartest person in this field use to dismiss this?" A piece that survives this chain is credible. A piece that doesn't has specific fixable problems instead of vague anxiety about whether it's good enough.

**A hiring decision memo:** Blind spot analysis is especially valuable here. Who is not represented in the evaluation process? What skills are you assuming the role requires because of how the role was previously filled, not because of what it actually needs? Adversarial review surfaces the case against the hire — not to prevent making it, but to ensure you've accounted for the risks before you commit.

**A board update:** Replace investor_mode with the appropriate stakeholder mode (a board member has different concerns than a seed investor, but the analytical structure — unit economics, moat, execution risk, burn model — transfers directly). Assumption testing on a board update is particularly useful because boards often accept founder framing without realizing they're doing so. Surface those assumptions before the meeting, not during it.

**A strategy document:** Inversion is the core module here. Before finalizing a strategic plan, run the full inversion pass: what would guarantee this strategy fails? The failure modes are your highest-priority risk mitigation items. Add blind spot analysis to find the stakeholder perspectives missing from the strategy (regulators, frontline employees, future competitors) and second_order_effects.md to trace what happens two steps downstream when the strategy is actually implemented.

The pattern is always the same: you do your best work, then you critique it as if you didn't write it. The gap between those two things is where the most important problems live.
