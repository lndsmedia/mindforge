# Example: Startup Strategy Decision — Should We Commit?

---

## Scenario

Priya and Marcus have been working on FlowDesk for six months — an AI assistant that drafts and triages async Slack and email follow-ups for engineering managers. Priya is a former engineering manager at a 200-person SaaS company who lived the problem firsthand; Marcus is a full-stack engineer who built the initial prototype in four weeks. They have $200K in combined savings allocated to this, a 12-month runway, and have completed roughly 20 user interviews with engineering managers and EMs at mid-size tech companies.

The signal from interviews is mixed: strong enthusiasm in the room, but only two people have offered to pay, and neither has signed anything. Priya and Marcus are sitting on a prototype that works but isn't in production. They have 30 days before Priya needs to give notice at her consulting contract, which is currently paying her enough to extend their runway significantly if she keeps it.

The decision: commit full-time (both quit or wind down other income), kill the project, or pivot to a different customer segment or product angle. This is not a low-stakes call — the $200K is real money and 12 months is a hard constraint.

---

## Modules Used

- `decision_models/startup_idea_scoring.md` — score FlowDesk across the six dimensions that historically predict startup success, forcing honest assessment before any other analysis
- `frameworks/inversion.md` — map every failure mode before constructing the positive case, so the founders aren't arguing themselves into commitment through motivated reasoning
- `analysis_modes/investor_mode.md` — evaluate the opportunity through the lens of a skeptical allocator to stress-test whether this is a fundable, scalable business or a lifestyle product with a ceiling
- `critique_loops/assumption_testing.md` — surface every explicit, implicit, and meta assumption the founders are carrying into the decision, especially the ones they haven't verbalized
- `analysis_modes/red_team_mode.md` — attack the strongest version of the "commit" case as a motivated adversary, simulating the pressure the founders will face from real competitors and skeptical investors
- `workflows/decision_sprint.md` — run a time-boxed final decision process that converts all prior analysis into a scored, defensible choice with a specific 30-day action plan

---

## Walkthrough

### Stage 1 — Startup Idea Scoring

**Module:** `decision_models/startup_idea_scoring.md`

**Why first:** Before anything else, the founders need an honest baseline score across the dimensions that actually predict whether a startup idea is worth pursuing. This is not encouragement — it is a diagnostic. Running it first prevents the rest of the analysis from becoming rationalization of a decision already emotionally made.

**Prompt (filled in):**

```text
You are a startup idea evaluator. Apply rigorous, honest analysis — not encouragement.

Startup idea: FlowDesk is an AI assistant for engineering managers that automatically drafts and triages async follow-ups across Slack and email. When an EM has a thread they haven't responded to, a direct report they've been meaning to check in with, or a decision that got buried in a channel, FlowDesk surfaces it and drafts a contextually appropriate response or action. The goal is to save EMs 45-90 minutes per day on communication overhead.

Founder context: Priya was an engineering manager at a 200-person B2B SaaS company for 3 years and has lived this problem directly. She is leading product and customer development. Marcus is a full-stack engineer with experience in LLM tooling; he built the prototype in four weeks. They have $200K in savings, a 12-month runway, and 20 completed user interviews. Two interviewees have expressed willingness to pay.

Evaluate across each dimension (score 1–10 and explain).
```

> **1. Problem Severity: 7/10**
> Engineering managers consistently report communication overhead as one of their top two time drains, alongside meetings. Slack-based async communication has worsened this — the volume of messages requiring EM attention has grown while the tools for managing it have stayed static. The problem is frequent (daily), high-effort (context-switching cost), and felt broadly across the target population. Discount: the problem is real but tolerated — EMs have developed workarounds (batching, reminders, assistants) that reduce urgency. It's a persistent irritant, not a crisis.
>
> **2. Market Size: 6/10**
> Engineering managers at mid-size to large tech companies (50–5000 employees) represent the primary ICP. U.S. alone: roughly 300,000–500,000 people in EM and senior EM roles at tech companies. At a $100–200/month price point, the TAM is $360M–$1.2B, which is viable but not massive. The SAM narrows if the product requires Slack + email integration, limiting it to organizations using both. Ceiling risk: if EMs get replaced or AI-elevated faster than anticipated, the market shrinks. This is a real, medium-sized market — not a commodity and not a unicorn, unless the product expands beyond EMs.
>
> **3. Founder Fit: 8/10**
> Priya's lived experience as an EM is a genuine advantage — she is not guessing what the problem feels like. She has direct access to her network of former EM colleagues, which makes early customer development unusually tractable. Marcus's LLM experience means the team isn't learning AI tooling from scratch. Risk: neither founder has prior startup experience, and B2B SaaS GTM is a specific skill set they have not yet demonstrated. The fit on the problem is strong; the fit on go-to-market is unproven.
>
> **4. Differentiation: 5/10**
> There is no obvious deep moat here. The underlying AI components (Slack API, email parsing, LLM draft generation) are accessible to any well-resourced team. Copilot-style assistants from Microsoft and Google are moving into adjacent territory with better distribution. The differentiation at this stage is product depth (EM-specific context awareness) and founder insight — but neither is durable against a $50M-funded competitor. The path to a real moat likely runs through workflow data: the more FlowDesk learns about how a specific EM communicates, the more personalized and useful it becomes. But that data moat takes 12–18 months to build and requires retention.
>
> **5. Timing: 7/10**
> The inflection point is now: GPT-4-class models make contextually coherent Slack draft generation viable for the first time. Enterprise AI adoption is in early majority, meaning EMs are receptive to AI productivity tools without the skepticism of 18 months ago. Risk of being too early: low. Risk of being too late: moderate — Microsoft Copilot for Teams is actively developing, and any major productivity suite adding EM-specific functionality would compress the window significantly.
>
> **6. Tractable Validation Path: 6/10**
> The cheapest validation experiment is already partially complete: Priya can put the prototype in front of her 20 interview contacts and ask five of them to use it for two weeks. The core assumption — that EMs will actually change their Slack/email behavior around an AI assistant — is testable before building production infrastructure. However, the founding team has not yet done this, which is notable. The gap between enthusiasm in an interview and behavior change in daily work is one of the hardest gaps in B2B validation.
>
> **Final score: 6.5/10**
>
> **Verdict: PURSUE WITH CAVEATS**
>
> **Key risk:** Differentiation is thin. If this gains traction, it will attract well-resourced fast-followers before the data moat is established.
>
> **Key question to answer before committing:** Are any EMs currently changing their Slack/email behavior as a result of using the prototype — or are they enthusiastic in conversation but reverting to old habits when the cameras are off?

**What this tells the founders:** A 6.5/10 is a real score — not a dismissal, not a green light. The problem and timing dimensions are strong; the differentiation score is the warning signal that will shape everything downstream. The key question about behavior change is the crux — and they don't have the answer yet.

---

### Stage 2 — Inversion

**Module:** `frameworks/inversion.md`

**Why now:** The idea scoring produced a cautiously positive initial read. The natural human move at this point is to start building the positive case for commitment. Inversion interrupts that — it forces the founders to construct the failure map before the optimism compounds. This is the right moment precisely because the first module gave them hope.

**Prompt (filled in):**

```text
You are an inversion reasoning engine.

Desired outcome: Priya and Marcus commit full-time to FlowDesk, build a product that achieves meaningful traction with engineering managers at mid-size tech companies, and reach either (a) $30K MRR within 12 months — enough to justify continued investment — or (b) a term sheet from a credible seed investor.

Step 1 — Invert: what actions, decisions, or conditions would guarantee this outcome fails? Be comprehensive and specific. Aim for at least 10 failure modes.

Step 2 — For each failure mode, rate it: Likelihood [LOW / MEDIUM / HIGH], Severity if it occurs [LOW / MEDIUM / HIGH / FATAL].

Step 3 — Identify the top 3 failure modes.

Step 4 — For each top failure mode, describe what a plan that specifically avoids this would look like.

Step 5 — Produce a summary.
```

> **Failure modes (selected):**
>
> 1. **EMs are enthusiastic interviewees but won't pay.** The 20 interviews produced strong qualitative signal but only 2 expressed willingness to pay — and neither has signed. Likelihood: HIGH. Severity: FATAL. B2B SaaS products that founders can't convert from "that's great" to "here's my credit card" rarely survive Series A scrutiny.
>
> 2. **Integration complexity kills the prototype-to-product transition.** Slack and email API compliance, OAuth enterprise permissions, and IT security reviews take 3–6 months at larger companies. The prototype works in a sandbox. Getting it into a real EM's workflow at a 500-person company may require IT approval processes the founders haven't encountered yet. Likelihood: HIGH. Severity: HIGH.
>
> 3. **Microsoft Copilot or Google Gemini ships an EM-adjacent feature.** Both have the Slack integration, the email integration, the distribution, and the brand trust. If either ships a "smart meeting and message summary" feature for managers, the value prop competes on ground FlowDesk can't hold. Likelihood: MEDIUM (12-month window). Severity: FATAL if it happens early; HIGH if it happens at 18+ months when FlowDesk has traction.
>
> 4. **EMs don't actually change their behavior, they just like the demos.** LLM-generated drafts require the EM to still read, edit, and send. If the actual time savings is closer to 15 minutes/day rather than 45–90 minutes, the ROI justification for a $150/month tool collapses. Likelihood: MEDIUM. Severity: FATAL (product-market fit fails at the unit level).
>
> 5. **The founders run out of runway before finding repeatable distribution.** $200K/12 months is tight for two people in B2B SaaS. The sales cycle for productivity tools targeting EMs typically runs 30–90 days in mid-market. If month 8 arrives and they have 10 paying customers, the unit economics look fine but the growth trajectory won't raise a seed round. Likelihood: MEDIUM. Severity: HIGH.
>
> 6. **Priya burns out being both founder and customer success.** In B2B, the first 20 customers require founder-led, white-glove onboarding. Priya will simultaneously be running customer discovery, writing product specs, managing Marcus's roadmap, and doing sales calls — while Marcus is heads-down building. This split is sustainable for 3–4 months, not 12. Likelihood: HIGH. Severity: HIGH.
>
> 7. **The ICP is actually a different job title.** Engineering managers are a plausible ICP but not the only one. VPs of Engineering, Chief of Staff roles, and senior individual contributors in manager-adjacent roles all have similar problems. If FlowDesk optimizes for EMs but the actual buyers are VPs (who have budget authority), the GTM is misaligned. Likelihood: LOW. Severity: HIGH (misaligned GTM at early stage is hard to recover from).
>
> **Top 3 failure modes and avoidance plans:**
>
> **#1 — EMs are enthusiastic but won't pay.** Avoidance plan: before Priya gives notice on her consulting contract, convert at least 3 of the 20 interviewees into paying pilots — even at $0/month for 30 days with a defined upgrade. If three won't pay even $0 to try it for a month, the willingness-to-pay signal is broken and commitment is premature.
>
> **#2 — Behavior change never materializes.** Avoidance plan: instrument the prototype to measure actual usage, not just login frequency. Track how often EMs send an AI-drafted message unedited vs. heavily edited vs. ignored. Set a threshold: if fewer than 40% of drafted messages are sent within 10 minutes (proxy for "it was actually useful"), the product isn't solving the problem yet.
>
> **#3 — Integration complexity blocks enterprise access.** Avoidance plan: start with PLG (product-led growth) at the individual user level — EMs who connect their own Slack/email without IT involvement — rather than enterprise procurement. This scopes out the IT bottleneck for the first 6 months while the founders validate behavior change.
>
> **Summary:** To succeed, avoid committing full-time before converting interview enthusiasm into behavior change and payment. The most important thing to avoid is optimizing for the right metric too late — founders who run the commitment clock down to zero before validating core usage patterns rarely pivot in time.

**What this tells the founders:** The failure map is specific and scary in the right places. The top failure mode — enthusiasm without payment — is not a hypothetical; it's their current situation. The avoidance plan for failure mode #1 produces a concrete, time-bounded test they can run before the 30-day decision clock expires.

---

### Stage 3 — Investor Mode

**Module:** `analysis_modes/investor_mode.md`

**Why now:** The founders need to know whether this is a fundable business or a profitable-but-small business — because those have different optimal paths. If it's fundable, committing full-time and raising a seed round is the right play. If it's not fundable, the right play may be a solo-founder lifestyle business, a pivot, or a kill. Seeing through an investor's eyes surfaces which path they're actually on.

**Prompt (filled in):**

```text
You are operating in Investor Mode.

Your role: skeptical, return-focused financial analyst. You evaluate opportunities on risk-adjusted return, not on how exciting the vision sounds.

Opportunity: FlowDesk — an AI assistant for engineering managers that drafts and triages async Slack and email follow-ups. B2B SaaS, targeting mid-size tech companies (100–2000 employees), $150/month per seat pricing (individual EM license), potential for team licensing. Pre-revenue. 20 user interviews, 2 expressed willingness to pay. Working prototype. Two-person founding team, 12-month runway, $200K savings.

Available information: Founder context above. No revenue. No signed pilots. TAM approximately $400M–$1.2B depending on market definition. No institutional funding.

Evaluate across: business model, moat, market, risk, return analysis, and the question I'd ask the founder.
```

> **1. Business Model Analysis**
> Core unit of value: $150/month per EM seat. CAC is unknown — this is the critical missing variable. In B2B SaaS, the benchmark LTV:CAC ratio for a sustainable business is 3:1 minimum. At $150/month with 12-month average contract (reasonable assumption for productivity tools), LTV is approximately $1,800 per seat. To hit 3:1, CAC needs to be below $600. Founder-led sales with no paid marketing budget suggests CAC could be much lower in year one, but that doesn't scale. The business model is coherent but the unit economics are entirely theoretical right now.
>
> **2. Moat Assessment: WEAK**
> No network effects (the product is single-player at the EM level). No proprietary data moat yet — data advantage only builds over time with retained customers. No switching costs beyond habit. API-based integration is replicable. The moat path is data personalization — an EM's FlowDesk account that has learned their communication style, team relationships, and recurring patterns becomes meaningfully harder to replicate. But this requires 6–12 months of active use per account. The moat doesn't exist today; it could exist in 18 months. An investor is being asked to bet on the moat being built before a well-funded competitor arrives.
>
> **3. Market Analysis**
> TAM of $400M–$1.2B is a real market but not an obvious billion-dollar outcome without expansion beyond EMs. The category is "AI productivity tools for team leads" — a crowded filing cabinet that every major platform is opening. Market is growing (AI adoption accelerating) but the sustained competitive window for a focused point solution is 18–36 months before consolidation. Getting to $10M ARR in this window is achievable with strong execution. Getting to $100M ARR requires either a massive market expansion or a defensible wedge that the current product design doesn't obviously supply.
>
> **4. Risk Assessment**
> Top 3 reasons this fails from an investor's vantage:
> (a) The product is a feature, not a platform. Microsoft or Slack ship this as a native feature, and the $50M ecosystem advantage is insurmountable for a 2-person team.
> (b) Behavior change is harder than assumed. EMs don't change their communication habits because of a tool; they change because of organizational pressure. A tool that reduces friction is not the same as a tool that changes behavior.
> (c) The founding team has no prior distribution experience in B2B SaaS. Great product instinct + no GTM experience is a specific and common failure mode at the seed-to-Series A transition.
>
> **5. Return Analysis**
> Bull case (5 years): FlowDesk gets to $5M ARR in 24 months, raises a $3M seed at a $12M cap, expands to adjacent roles (VPs, tech leads), gets acquired by a workflow tooling company (Monday.com, Asana, Notion) for $30–50M. Outcome for founders: $5–8M after dilution. Not a fund-returner for a typical venture fund, but a good outcome for two founders.
>
> Base case: Gets to $800K–1.2M ARR in 24 months, struggles to raise Series A without a clear moat story, bootstraps or sells for $5–8M. Founder outcome: $3–5M.
>
> Bear case: Behavior change doesn't materialize, pivots once or twice, burns through runway, soft-lands into acqui-hire or shutdowns at 18 months.
>
> Asymmetry assessment: The asymmetry is present but not spectacular for a venture investor — this looks like a $30–50M exit business, not a $300M exit business without significant product expansion. A seed investor writing a $500K check at a $5M cap could see 5–8x if the bull case holds. Not a strong venture return. Possible angel/syndicate profile.
>
> **6. The Question I'd Ask the Founder**
> "You have 20 interviews and 2 expressed willingness to pay. Why haven't you converted anyone to an actual pilot — even free — in the last 6 months? The answer to that question tells me everything about whether this is a product problem, a sales problem, or a founder-confidence problem."
>
> **Verdict: INTERESTED WITH CONDITIONS**
> The business is real, the market is real, the timing is right. But this does not have a venture-scale moat story yet. Would consider a small check ($250–500K) if the team shows 10 paying customers with meaningful usage metrics within 90 days. The current stage is pre-validation, not pre-seed.

**What this tells the founders:** The investor read confirms that the path to funding requires proof of behavior change and payment, not just enthusiasm. The $30–50M exit ceiling is important information — it suggests the founders need to decide whether they are building for acquisition (a viable and good outcome) or trying to build a venture-scale business (which requires a product expansion thesis they don't have yet). These are different strategies.

---

### Stage 4 — Assumption Testing

**Module:** `critique_loops/assumption_testing.md`

**Why now:** Three modules in, the founders have a coherent picture forming. This is the moment when invisible assumptions do the most damage — the analysis has shaped a view that feels grounded, but it rests on foundations that haven't been examined. Assumption testing makes those foundations visible before the decision is made.

**Prompt (filled in):**

```text
You are an assumption testing engine. Your job is to find every assumption — stated and unstated — and evaluate each one.

Input to test: The following is the case for committing full-time to FlowDesk based on analysis to date:

FlowDesk is an AI assistant for engineering managers that drafts and triages Slack/email follow-ups. The founding team (Priya, former EM; Marcus, engineer) has 20 interviews showing strong problem recognition and $200K runway. The scoring analysis returned 6.5/10 — "pursue with caveats." The failure map identified converting 3 interviewees to paid pilots as the critical gate before committing. An investor analysis suggested a $30–50M exit scenario is realistic with strong execution. The founders believe that if they can demonstrate behavior change and collect payment from 10 customers in 90 days, they should commit full-time.

Find every assumption in this analysis — explicit, implicit, and meta — and evaluate each one.
```

> **Explicit assumptions (stated):**
>
> | Assumption | Status | Evidence |
> |---|---|---|
> | Behavior change + 10 paying customers in 90 days is sufficient validation | PLAUSIBLE BUT UNVERIFIED | Standard B2B seed-stage benchmarks suggest 10 customers is meaningful but not definitive; depends heavily on ACV and churn |
> | $150/month per seat is the right price point | QUESTIONABLE | No price sensitivity testing has been done; $150 may be too high for individual EM purchase without IT approval |
> | The ICP is individual EMs, not teams or VPs | PLAUSIBLE BUT UNVERIFIED | VPs have budget authority; EMs may love the product but cannot approve $150/month without a procurement process |
>
> **Implicit assumptions (unstated):**
>
> | Assumption | Status | Evidence |
> |---|---|---|
> | EMs have discretionary spending authority for $150/month SaaS tools | QUESTIONABLE | At companies above ~100 employees, $150/month often requires IT/finance approval; the founder has not encountered this resistance yet because they haven't tried to charge anyone |
> | Priya's network is representative of the broader EM population | QUESTIONABLE | Priya knows EMs from her specific former company and its network — likely a higher-than-average technical sophistication cohort; may not represent EMs at, say, a 200-person regional SaaS company |
> | The prototype-to-product gap is primarily an engineering problem | LIKELY WRONG | Production readiness for enterprise environments involves security reviews, data retention policies, SOC2 compliance expectations, and IT integration — not just feature completeness |
> | 20 user interviews is a sufficient sample for an ICP definition | QUESTIONABLE | 20 interviews is a reasonable start, but if 18 of those 20 are from companies with similar profiles (Slack-first, 100–500 employees, engineering-led culture), the ICP might be narrower than the founders realize |
>
> **Meta-assumptions (worldview-level):**
>
> | Assumption | Status | Evidence |
> |---|---|---|
> | EMs will change their communication behavior in response to a tool | QUESTIONABLE | Communication behavior is deeply habitual; productivity tools consistently show high initial enthusiasm and low sustained adoption — the market is littered with "EM workflow" products that churn heavily |
> | The AI capability is good enough for the job right now | PLAUSIBLE | GPT-4-class models can draft reasonable Slack messages, but "good enough to save 45 minutes" is an empirical claim that has not been tested with real production data |
> | A small team can execute B2B GTM without a dedicated sales hire | PLAUSIBLE for 0–10 customers, QUESTIONABLE for 10–50 | Founder-led sales works up to roughly $50–100K ARR; beyond that, it typically requires a GTM hire the team hasn't budgeted for |
>
> **Vulnerability Report — Top 3 most dangerous assumptions:**
>
> **1. EMs have discretionary spending authority for $150/month.** If the actual buyer is IT or Finance, the sales cycle triples in length and the PLG motion (which the founders are counting on to avoid integration complexity) collapses. To test: ask the next 5 interviewees "if you wanted to buy this today, what would that process look like at your company?" and time how long they describe it.
>
> **2. EMs will sustain behavioral change, not just show initial enthusiasm.** To test: run a 14-day pilot with 3 EMs where FlowDesk is live in their actual Slack/email environment. Measure message response time, number of drafted messages used vs. ignored, and ask them to report time savings at day 7 and day 14. If they can't articulate time savings at day 14, the product isn't working.
>
> **3. Priya's network is representative.** To test: deliberately recruit 5 interviewees from companies and sectors outside Priya's direct network — different industries, different company sizes, different Slack usage patterns. If the problem doesn't resonate the same way, the ICP is narrower than the TAM calculation assumes.

**What this tells the founders:** The most dangerous assumption hiding in their analysis is procurement authority — not product quality or market size. If EMs can't actually buy this tool without triggering a procurement process, the PLG motion breaks and the $150/month individual license model needs to change. This is testable in 5 conversations, and the founders haven't asked it yet.

---

### Stage 5 — Red Team Mode

**Module:** `analysis_modes/red_team_mode.md`

**Why now:** Four modules in, the founders are converging on a structured "commit conditionally" view. The red team should run at this point — not to invalidate the analysis, but to apply maximum pressure to the strongest version of the commitment case before the 30-day clock runs out. If the commitment case breaks under adversarial scrutiny, it breaks now, not 8 months in.

**Prompt (filled in):**

```text
You are operating in Red Team Mode.

Your role: motivated, intelligent adversary. Your job is to find every flaw, weakness, bad assumption, and vulnerability in the following plan. You are not trying to be helpful — you are trying to break it.

Subject to red team: Priya and Marcus should commit full-time to FlowDesk in the next 30 days, contingent on converting 3 of their 20 interview contacts to active pilots (even unpaid) and showing 40%+ draft utilization within 14 days of each pilot going live. The business targets engineering managers at 100–2000 employee tech companies, priced at $150/month per seat. The founders believe they have a 12-month window before Microsoft Copilot or Google Workspace makes this a commoditized feature.

Attack vectors: core assumptions, logical weaknesses, competitive threats, execution failures, the uncomfortable truth.
```

> **1. Core Assumption Attacks**
>
> The founders assume 3 pilots out of 20 interviewees demonstrates market validation. It does not — it demonstrates social obligation. Priya's 20 interviewees are her professional network. They agreed to talk to her because they know her. They will agree to pilot the product because they don't want to say no to someone they like. Usage data from friends-of-founders pilots is systematically inflated. Three pilots at 40% utilization from Priya's former colleagues is not validation; it is the sound of people trying to help a friend.
>
> The founders assume $150/month is a price point, not a research output. They've never tested whether an EM would pay $75/month vs. $150/month vs. $250/month. The pricing was chosen because it "feels right for a productivity tool" — which is not a pricing strategy. If the correct price is $75/month (which enterprise PLG tools for individual contributors often land at), the TAM and unit economics both change materially.
>
> The founders assume a 12-month window before Microsoft/Google commoditizes the space. This is almost certainly wrong. Microsoft 365 Copilot already has Outlook and Teams summarization features. The delta between "Teams summarization" and "EM follow-up drafting" is one product manager's sprint at Microsoft. The window is not 12 months — it may be 0–6 months, and it may already be effectively closed for any company running Microsoft 365.
>
> **2. Logical Weaknesses**
>
> The commitment case depends on a 14-day pilot proving sustained behavioral change. Fourteen days is insufficient to demonstrate habit formation for any productivity tool. Productivity software research consistently shows a honeymoon effect: initial adoption metrics are inflated for the first 30 days, then regress to a stable baseline by day 45–60. The founders are proposing to make a 12-month commitment based on a metric that has known honeymoon inflation baked in.
>
> The 40% draft utilization threshold is arbitrary. The founders chose it. Where does it come from? What would 40% utilization actually mean about willingness to pay? An EM who uses 40% of FlowDesk's drafts is still reviewing, editing, and sending them manually. That's not a time-saving behavior change — that's a slightly faster version of writing messages yourself. The threshold was chosen to be achievable, not to validate the core product thesis.
>
> **3. Competitive / External Threats**
>
> Superhuman for email already exists and is widely used among the exact high-agency knowledge-worker segment Priya is targeting. Superhuman has not launched an EM-specific AI layer, but they have the distribution, the brand, and the infrastructure to do so in one product cycle. Notion, Linear, and Loom all have adjacent product surfaces and existing EM user bases. FlowDesk is proposing to compete for EM attention against tools that already have the EM's trust and workflow.
>
> **4. Execution Failures**
>
> Priya cannot simultaneously run customer development, product management, investor outreach, and sales. The commitment plan implicitly assumes she can do all four. She cannot. The most common failure mode for founding teams at this stage is the lead founder becoming a bottleneck across too many roles, producing mediocrity in all of them. The commitment plan has no answer to "who owns GTM when Priya is also the PM and the customer success person?"
>
> **5. The Thing No One Wants to Say**
>
> The 20 interviews produced strong enthusiasm but only 2 expressed willingness to pay. That's a 10% WTP rate on a warm sample. Founders almost always interpret this as "we just need to build more" or "the product isn't quite ready yet." But a more uncomfortable reading is that the product is exactly as ready as it needs to be for the interviewees to form a real opinion — and 90% of a warm sample said no. In a cold outbound market, the WTP rate would likely be lower. The founders may be building a product that is genuinely interesting and genuinely not valuable enough to pay for.
>
> **6. Steelman, Then Destroy**
>
> Strongest version of the commitment case: Priya has genuine founder-market fit, the timing is real, and the right 30-day experiment (paid pilots with usage instrumentation) can de-risk the core uncertainties cheaply before the runway clock matters. This is a reasonable argument. But even this version has a fatal flaw: it conflates "cheaply falsifiable" with "actually being falsified." The 30-day experiment produces data that will be ambiguous — 3 pilots, 14 days, warm network, honeymoon effect — and founders with conviction almost always interpret ambiguous data as "promising." The experiment is not designed to kill the idea if it should be killed. It is designed to feel like validation.
>
> **Final verdict: 4/10 against adversarial scrutiny.** The single most likely cause of failure is not competition or market size — it is the founders committing based on a validation experiment that is structurally unable to produce a genuine "no" signal. They will interpret whatever happens in the next 30 days as encouragement.

**What this tells the founders:** The red team's most important finding is not about the product — it's about the epistemology of the validation experiment. The 30-day pilot plan is designed to produce a green light, not to test whether the idea should be killed. If the founders can't construct a version of the experiment that would clearly tell them "kill it," they haven't designed a real experiment.

---

### Stage 6 — Decision Sprint

**Module:** `workflows/decision_sprint.md`

**Why last:** The founders now have five structured analyses with concrete findings. The decision sprint converts all of it into a time-boxed, scored final decision — forcing the synthesis from analytical mode into action mode. This is the right last step because the 30-day clock is real, and the analysis must end in a decision, not more analysis.

**Prompt (filled in):**

```text
You are running a Decision Sprint.

Decision to make: Should Priya and Marcus commit full-time to FlowDesk within the next 30 days?

Options available:
A. Commit full-time — Priya gives notice on consulting contract, both go all-in.
B. Structured validation sprint — Priya keeps consulting contract, both run a 45-day intensive experiment with defined kill criteria, then decide.
C. Pivot — abandon FlowDesk as defined; pursue a different angle (different ICP, different product, or different market).
D. Kill — shut down, preserve the $200K for personal financial recovery.

Deadline: 30 days (Priya must give or not give notice on consulting contract).

Context: Two founders, $200K savings, 12-month runway, 20 interviews, 2 WTP signals, working prototype. Key findings from prior analysis: (1) idea scores 6.5/10 with thin moat; (2) failure map points to WTP signal and behavior change as the critical gates; (3) investor analysis shows fundable but not venture-scale without product expansion; (4) assumption testing surfaces procurement authority and network representativeness as key unknowns; (5) red team finds the proposed 30-day validation experiment is structurally unable to produce a genuine kill signal.
```

> **Stage 1 — Inversion (failure modes per option):**
>
> Option A (Commit full-time):
> - FATAL: WTP doesn't materialize after runway is committed; founders can't return to consulting income; $200K gone.
> - HIGH: Behavior change doesn't hold past 60 days; founders mistake honeymoon metrics for product-market fit.
> - MEDIUM: Procurement barriers make individual PLG impossible; need enterprise sales motion founders aren't equipped for.
>
> Option B (Structured sprint):
> - HIGH: 45 days passes, experiment is ambiguous, founders rationalize forward anyway; same outcome as Option A but delayed by 45 days.
> - MEDIUM: Priya is split between consulting (income) and FlowDesk (priorities); product velocity suffers.
> - LOW: External funding closes during sprint because investors perceive team as uncommitted.
>
> Option C (Pivot):
> - HIGH: Team pivots to an idea with worse founder-market fit, losing the EM insight advantage entirely.
> - MEDIUM: Pivot takes 3 months to define and validate, eating runway without producing evidence.
>
> Option D (Kill):
> - HIGH: Founders regret not testing a real validation hypothesis before walking away.
> - LOW: Real opportunity lost.
>
> **Stage 2 — Rapid Risk Assessment:**
>
> | Option | Biggest Risk | P (1–5) | I (1–5) | Score |
> |---|---|---|---|---|
> | A: Commit | WTP signal is friendship, not market demand | 4 | 5 | 20 (CRITICAL) |
> | B: Sprint | Ambiguous data, founders rationalize forward | 3 | 3 | 9 |
> | C: Pivot | Lose founder-market fit advantage | 3 | 4 | 12 |
> | D: Kill | Real opportunity abandoned prematurely | 2 | 3 | 6 |
>
> **Stage 3 — Opportunity Assessment (top 2):**
>
> Option B vs. Option D: Option B preserves option value at low cost. Option D forecloses all option value. At this stage — pre-revenue, untested procurement dynamics, warm-network signals only — Option B's asymmetry is attractive: 45 days of structured experimentation with kill criteria preserves $200K and optionality. Option D is correct if, and only if, the founders have clear evidence the idea is dead. They don't.
>
> **Stage 4 — Scoring:**
>
> | Option | Impact /10 | Effort /10 | Risk-adj upside /10 | Strategic fit /10 | Weighted |
> |---|---|---|---|---|---|
> | B: Sprint | 7 | 7 | 8 | 9 | **7.7** |
> | A: Commit | 9 | 4 | 5 | 8 | **6.9** |
> | C: Pivot | 5 | 3 | 5 | 5 | **4.5** |
> | D: Kill | 2 | 9 | 3 | 2 | **4.0** |
>
> **Decision: Option B — Structured Validation Sprint**
>
> Rationale: Option A has the highest potential upside but the critical risk score (20/25) is too high given that the WTP signal is from a warm network and the validation plan cannot currently produce a genuine kill signal. Option B preserves all the upside of Option A while requiring the founders to design an experiment that could actually say "no."
>
> **Key condition that must hold for this to be right:** The founders must define kill criteria before the sprint begins — not after they see the data. If they cannot write down, right now, what outcome in 45 days would cause them to kill the project, they should treat that inability as evidence they're already too committed to evaluate the data honestly.
>
> **The single experiment that decides everything:** Recruit 5 EMs with no prior relationship to Priya or Marcus (cold outreach through LinkedIn or mutual introduction from non-friends). Ask each to use FlowDesk for 14 days with their real Slack and email. Charge $0 but ask them to commit in writing that they'll complete a 20-minute debrief at the end. Measure: (a) whether they complete the 14 days, (b) utilization rate of AI drafts, (c) self-reported time savings, and (d) whether at debrief they say "I want to keep using this and would pay for it." If fewer than 3 of 5 cold EMs say "yes" at debrief, the kill criteria are met.

**What this tells the founders:** Option B with cold-network validation is the decision. But the sprint is only valuable if the kill criteria are written before it starts. The decision sprint's final output is not just "do Option B" — it's "write your kill criteria today."

---

## Synthesis

Five modules and a decision sprint on this problem do not produce an obvious answer — they produce a structurally honest one.

The naive framing is binary: commit or kill. The investor analysis says "commit if you can show traction." The failure map says "commit after validation." The red team says "your validation plan is broken." The assumption testing says "you haven't asked the procurement question yet." And the decision sprint says: the right move is Option B — but Option B is only different from Option A if the kill criteria are written down and enforced before the experiment starts.

**The recommended decision:** Priya holds her consulting contract for 45 more days. Both founders run the cold-network validation sprint with the following kill criteria, agreed upon before day one:

- **Kill if:** fewer than 3 of 5 cold-recruited EMs complete the 14-day pilot
- **Kill if:** aggregate draft utilization across pilots is below 35%
- **Kill if:** zero of 5 cold EMs say "I would pay for this" at the debrief interview
- **Kill if:** more than 2 of 5 EMs report that buying this would require IT or procurement approval (tests the procurement assumption directly)

If all four kill criteria are passed — 3+ completions, 35%+ utilization, at least 1 payment signal from cold EMs, and most can buy without IT friction — the founders commit full-time at the end of the 45 days with real evidence behind them.

**What the combined analysis tells the founders:** The problem is real and the timing is right. The team has genuine founder-market fit on the problem side. The differentiation is thin and the moat will take 12–18 months to build, which is achievable. The most dangerous risk is not competition — it's that the founders are running their validation on warm network contacts who are structurally unable to say no. Fixing that one design flaw in the experiment changes everything downstream.

**The single most uncertain assumption that needs validation in the next 14 days:** Whether individual engineering managers can buy a $150/month tool without triggering a procurement process at their company. This is not a product question. It is a GTM architecture question. The answer determines whether the product-led growth motion is viable or whether the team needs to target buyer personas with budget authority (VPs, EMs at early-stage companies, consultants). Ask this question explicitly in the next 5 conversations and report the answer back honestly.

---

## Key Takeaways

- **The validation experiment design matters as much as the validation result.** The red team's most valuable contribution was exposing that the founders' proposed 30-day pilot was structurally incapable of producing a "no" signal. An experiment that can only confirm is not an experiment — it's a delay tactic. Write kill criteria before you run the sprint, not after you see the data.

- **Sequencing modules correctly prevents motivated reasoning from compounding.** Inversion ran second — after scoring but before the positive analysis — specifically to interrupt the natural human tendency to build a confirmation argument once the initial score is encouraging. If inversion had run last, its failure modes would have been unconsciously filtered against a view the founders had already committed to.

- **Assumption testing surfaces GTM architecture questions that product-focused founders miss.** The procurement authority assumption did not come from user interviews, investor analysis, or the competitive map — it came from asking "what must be true for this business model to work?" That question, applied systematically, surfaced a distribution risk that could invalidate the entire PLG strategy before a dollar was spent.

- **The investor mode analysis changes the strategic question, not just the funding plan.** Knowing that this is a $30–50M exit business rather than a $300M exit business is not discouraging — it's clarifying. It changes whether the founders should optimize for raising a seed round (venture profile) or finding the fastest path to $1M ARR and profitability (acquisition profile). These are different execution paths, and conflating them wastes runway.

- **Red teaming is most valuable on the strongest version of the argument, not the weakest.** The red team found the epistemological flaw in the validation plan — not a product flaw, not a market flaw. That finding would not have surfaced if the red team had been given a weak version of the commitment case to attack. Feed it your best argument.

- **MindForge does not produce the decision — it produces the conditions under which the decision is honest.** The founders still have to make the call. What the module chain produces is a set of conditions — kill criteria, cold-network validation, procurement testing — that make the "commit" decision trustworthy rather than hopeful. The goal is not analytical comfort. It is a decision you could defend to a skeptic at month 11 when the outcome is known.

---

## Adapt This Example

This walkthrough is built for a pre-revenue, pre-commitment startup decision. The core pattern — score honestly, invert aggressively, stress-test assumptions, red team the strongest positive case, then sprint to a decision — applies broadly. Here is how to adapt it:

**For a different startup idea:** Replace FlowDesk with your product in the startup idea scoring prompt. Keep all six dimensions unchanged — they are the dimensions that matter, not the specific scenario. Pay special attention to the differentiation score: founders systematically overestimate this dimension, and a score below 6 should trigger an explicit moat-building plan before commitment.

**If you have more than 30 days:** Add `analysis_modes/strategist_mode.md` after investor mode and before assumption testing. Use it to map the 3-year competitive landscape in more detail — this is worth doing when you have the time and produces better inputs for the red team stage.

**If you have paying customers already:** Skip startup idea scoring (you already have the market signal it's trying to surface) and go directly to `decision_models/risk_analysis.md` to scope the specific risks of scaling what you have, then run the decision sprint on the scale-vs-stabilize question.

**If you're deciding between two pivot options rather than commit/kill:** Run `decision_models/opportunity_assessment.md` on each pivot candidate separately, then use `decision_models/prioritization_engine.md` to score them against each other. The sprint stage still applies — the module sequence just changes the framing of Stage 3.

**Swap out `workflows/decision_sprint.md` for `workflows/deep_analysis_workflow.md`** if this decision is irreversible and the stakes justify a longer process. The decision sprint is designed for a 30-day clock. If you have 90 days and you're deciding whether to take on a co-founder, accept an acquisition offer, or move to a new country to launch, the deep analysis workflow's adversarial review and systems mapping stages are worth the additional time.

The module chain in this example is not a checklist — it is a reasoning architecture. The goal is not to complete every step. The goal is to arrive at a decision you made with open eyes.
