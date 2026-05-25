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

## When Not to Use

- For routine, low-stakes decisions where the analysis cost exceeds the decision impact (e.g., choosing a meeting time or picking a color scheme)
- When the decision is already irreversible — at that point, use post-mortem frameworks rather than prospective risk analysis
- As a substitute for expert judgment in highly specialized domains (e.g., medical, legal, structural engineering) where domain-specific risk frameworks apply
- When the team is in execution sprint mode and a full risk analysis would introduce more delay than the highest-scored risk itself would cause — use a rapid 3-risk gut-check instead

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

```text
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

## Input Variables

| Variable | Description | Example |
|---|---|---|
| `[DESCRIBE WHAT IS BEING EVALUATED]` | The initiative, decision, or project being risk-assessed | "Launching a self-serve B2B SaaS product in Q3" |
| `[RELEVANT BACKGROUND — TEAM SIZE, TIMELINE, CONSTRAINTS, STAGE]` | Contextual details that shape which risks are plausible and how severe they are | "4-person team, 10-week runway, no existing paying customers, pre-seed stage" |

---

## Example Input

**Initiative or decision:** Launching a self-serve B2B onboarding flow for a SaaS analytics product

**Context:** 5-person engineering team, 12-week timeline to soft launch, currently in closed beta with 8 design partners, no dedicated QA role, third-party auth via Auth0, data pipeline depends on a single BigQuery connection

---

## Example Output

**Step 1 — Risk Identification (sample)**

1. Auth0 rate limits or API breaking changes block onboarding flow at launch
2. BigQuery single-point-of-failure causes data pipeline outage during demos
3. Self-serve signup funnel has poor conversion due to unclear onboarding UX
4. Engineering team underestimates integration complexity — slips 3+ weeks
5. Design partners churn before public launch, removing social proof
6. Competitor ships a comparable self-serve offering first
7. No QA role means regressions slip into production
8. GDPR/data residency requirements surface from EU beta users post-launch
9. Key engineer leaves mid-sprint (single point of knowledge on pipeline)
10. Stripe billing integration delays block monetization at launch

**Step 2 & 3 — Priority Matrix (top risks)**

| Risk | Probability | Impact | Score | Flag |
|---|---|---|---|---|
| Engineering timeline slip | 4 | 4 | 16 | CRITICAL |
| BigQuery outage | 3 | 5 | 15 | CRITICAL |
| Poor onboarding UX conversion | 4 | 3 | 12 | High |
| QA regressions in production | 3 | 4 | 12 | High |
| Auth0 breaking change | 2 | 4 | 8 | Medium |
| Competitor ships first | 2 | 3 | 6 | Medium |

**Step 4 — Mitigation Plans**

- **Engineering timeline slip** — Mitigation: Cut scope to core onboarding flow only; remove analytics dashboard from v1. Owner: Engineering lead. Early warning: Week 4 milestone missed by >3 days.
- **BigQuery outage** — Mitigation: Add read replica + circuit breaker with graceful degradation message. Owner: Data infra engineer. Early warning: Uptime monitor alert at >200ms p99 latency.

**Step 5 — Residual Risk Assessment**

Overall risk level: **MEDIUM** — Proceeding is warranted with the two CRITICAL mitigations in place before launch date.

---

## Quality Checklist

- [ ] At least 10 risks identified, each with a named mechanism (not just a category)
- [ ] All six risk categories are represented in the identification step
- [ ] Every risk scoring ≥15 has a complete mitigation plan with a named owner
- [ ] Early warning indicators are observable and measurable, not vague ("slowing progress")
- [ ] Residual risk verdict is explicit — do not leave it implied
- [ ] Risk scores are calibrated relative to each other, not as standalone absolute values

---

## Limitations

- Risk scoring is inherently subjective — use it for comparison and prioritization, not absolute measurement
- Risks not imagined cannot be scored — consider using `inversion.md` in parallel to surface less obvious failure modes
- Mitigation plans require clear ownership to be actionable; a plan with no owner is just documentation

---

## Compatible Modules

- `inversion.md` (/thinking_patterns) — Run in parallel to surface non-obvious failure modes that forward-planning risk identification misses
- `opportunity_assessment.md` (/decision_models) — Use together when evaluating a new initiative: assess upside with opportunity_assessment, then stress-test with risk_analysis
- `decision_matrix.md` (/decision_models) — Feed risk scores as weighted criteria into a multi-option decision matrix
- `pre_mortem.md` (/decision_models) — Use as a qualitative complement; pre_mortem generates narrative failure stories that translate directly into risk_analysis line items
