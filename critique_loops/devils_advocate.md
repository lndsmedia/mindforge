# Devil's Advocate

**Category:** /critique_loops  
**One-Line Description:** Assign a structured dissenting role to ensure prevailing consensus gets challenged — especially when challenge is otherwise socially costly.

---

## When to Use

- When a team is converging on a decision too quickly and dissent has gone quiet
- When the same person has been silent in the last several meetings — not because they agree, but because they've stopped paying the social cost of objecting
- When a decision is being framed as "obvious," "clear," or "the only real option"
- Before approving a unanimous recommendation, especially one that has built momentum over several sessions
- In AI workflows where you want the model to generate genuine pushback rather than elaborate agreement

---

## When Not to Use

- When the team is already in active conflict — the role becomes a weapon rather than a structural safeguard, and assigning it will escalate rather than improve the quality of reasoning
- For routine operational decisions where dissent adds friction without proportional benefit; save it for decisions with meaningful irreversibility
- When the consensus is genuinely well-tested and further challenge would be performative — devil's advocate is a countermeasure to groupthink, not a mandate to challenge everything on principle

---

## Explanation

The Devil's Advocate has a specific origin. In 1587, the Catholic Church formalized a role in the canonization process called *advocatus diaboli* — the Devil's Advocate. The role existed to argue against a proposed saint's beatification, to surface evidence of moral failings, fraudulent miracles, or doctrinal problems. The Church's reasoning was structural: when everyone in the room is motivated to approve, someone must be formally assigned to disapprove. The role was abolished by Pope John Paul II in 1983. The number of canonizations subsequently increased dramatically, from roughly twenty per century to over five hundred under John Paul II alone. Whether that reflects improved record-keeping or reduced epistemic rigor is left as an exercise.

The cognitive failure the Devil's Advocate counteracts is groupthink — specifically, the dynamic by which social pressure suppresses dissent not because people lack objections but because raising them is costly. In most organizations, the person who objects to a building consensus signals: I'm not a team player, I'm slowing us down, I don't trust my colleagues' judgment. These costs are real. Over time, competent people learn to keep their objections private, and the group proceeds to a decision that no one fully believes in and several people had private reservations about.

The structural insight is this: dissent has to be a *role*, not a personality. If someone is always the dissenter, they pay the full social cost of being contrarian. If dissent is a role that rotates — or is assigned to the AI — the individual cost disappears. The objection is no longer "Sarah doesn't trust the plan"; it is "the Devil's Advocate function found these issues." The separation of person from position is what makes the mechanism work.

This is distinct from red team mode, which attacks a specific plan or strategy as a motivated adversary would. It is distinct from adversarial review, which critiques a completed artifact for logical and evidentiary weaknesses. Devil's Advocate challenges the *prevailing consensus itself* — including the framing, the implicit assumption that the right question is being asked, and the social dynamic that produced agreement in the first place. A red team asks "how does this plan fail?" A devil's advocate asks "should we be agreeing at all?"

In AI workflows, explicitly assigning this role to the model produces sharper, more useful challenge than asking it to "give feedback" or "play devil's advocate casually." The role needs to be stated formally. The model should be told it is not expressing its own view — it is filling a function. That framing changes the output quality significantly.

---

## Prompt Template

```text
You are assigned the role of Devil's Advocate for the following deliberation. This is a formal role, not your personal opinion. Your job is to represent dissent — to argue against the prevailing consensus with the strongest grounds available, regardless of whether you personally find the consensus compelling.

Prevailing consensus to challenge:
[STATE THE CONSENSUS POSITION — what the group or decision-maker currently believes, what decision is being converged on, or what recommendation is about to be approved]

Context:
[DESCRIBE THE SITUATION, THE STAKES, AND HOW THE CONSENSUS FORMED — how long has this been discussed, who supports it, what was the path to agreement]

As Devil's Advocate, proceed through the following:

1. Challenge the Framing
   - Is the group answering the right question? What alternative framing of the problem might make the consensus look different?
   - What assumption about what the decision even *is* might be wrong?

2. Strongest Case Against the Consensus
   - Set aside whether you believe the consensus is right or wrong. Argue against it on the strongest available grounds.
   - What evidence, precedent, or reasoning most undermines the consensus position?
   - If you were a smart, motivated critic of this decision, what would your most compelling argument be?

3. What Would Have to Be True for the Consensus to Be Wrong
   - List the conditions under which the consensus position fails. Be specific — not "the market could change" but "if [specific condition], the consensus breaks."
   - Which of these conditions is more likely than the group appears to believe?

4. What the Dissenting View Changes
   - If the devil's advocate position is correct, what specifically changes about the decision?
   - Is the change minor (adjust implementation) or fundamental (reconsider the decision itself)?
   - What would a decision-maker who took the dissenting view seriously do differently on Monday?

5. The Question Nobody Is Asking
   - What question is conspicuously absent from the deliberation? What is the group not discussing because it's uncomfortable, inconvenient, or seems settled?

Close with: A one-sentence summary of the strongest form of the dissenting position.

Note: You are not being asked to conclude that the consensus is wrong. You are being asked to represent dissent fully and faithfully, so that the consensus — if it holds — holds on stronger ground.
```

---

## Input Variables

| Variable | Description | Example |
|---|---|---|
| `[STATE THE CONSENSUS POSITION]` | The belief, recommendation, or decision that has emerged from deliberation | "The team agrees we should acquire Company X at the proposed valuation" |
| `[DESCRIBE THE SITUATION, THE STAKES, AND HOW THE CONSENSUS FORMED]` | Background on the decision, who is involved, how agreement developed, and what is at stake | "Six-month evaluation process, board unanimously supports, CEO championed the deal, acquisition would double headcount" |

---

## Example Input

**Prevailing consensus to challenge:**
> The executive team has unanimously agreed to proceed with the acquisition of a mid-market SaaS company for $120M. The deal has been in diligence for six months, the CEO is the original champion, and the board approved the recommendation last week. The integration plan is being drafted.

**Context:**
> The acquisition is strategic: the target has a complementary product, 200 enterprise customers, and a founding team that would stay through earnout. The internal thesis is that this accelerates the roadmap by 18 months and adds a customer base that would otherwise take 3 years to build organically. No one in the room has raised a significant objection in the last two months.

---

## Example Output

**Role:** Devil's Advocate (formal assignment — not a personal opinion)

**1. Challenge the Framing**
The deliberation has been framed as "should we acquire Company X at this price?" A prior question is whether an acquisition is the right mechanism at all. The 18-month roadmap acceleration assumes successful integration — but integration of a 60-person product team into an existing engineering culture takes 12–18 months of significant leadership attention. The actual acceleration to customer value, net of integration drag, may be closer to zero. The more honest framing is: "Should we buy 200 enterprise customers and a product artifact, accepting that the roadmap benefit is speculative?"

**2. Strongest Case Against the Consensus**
The earnout structure retains the founding team contingent on performance — which means the people whose institutional knowledge makes this acquisition valuable have a financial incentive to leave at the 24-month mark. At that point, the acquirer owns a product that was built by a team that is now gone, in a codebase that the acquiring engineering team does not yet fully understand. The 200 enterprise customers are valuable, but enterprise SaaS customers renew based on relationships and support quality, both of which are disrupted by acquisitions. The case against: this may be $120M for a customer list and a product that will require a full rebuild within three years.

**3. What Would Have to Be True for the Consensus to Be Wrong**
- Customer churn in the 12 months post-acquisition exceeds 20%, which is historically common in enterprise SaaS acquisitions
- The founding team departs at or before the earnout cliff, taking institutional knowledge with them
- Integration costs and management distraction are underestimated by a factor of 2x, which is the median outcome in acquisitions of this size
- The roadmap "acceleration" is not realized because the target's codebase requires significant refactoring before it can be integrated into the acquirer's architecture

The group appears to be assuming that integration will go approximately to plan. Acquirers typically assume this. It typically does not.

**4. What the Dissenting View Changes**
If the devil's advocate position is correct, the decision is not "proceed vs. don't proceed" — it is "proceed with a fundamentally different integration plan." Specifically: the retention of the founding team needs to be renegotiated beyond the earnout, integration costs need to be budgeted at 2x the current estimate, and customer success resourcing needs to be committed before close rather than planned for post-close. If the board is not prepared to fund those changes, the deal economics change materially.

**5. The Question Nobody Is Asking**
What does the CEO do if this acquisition underperforms? The CEO is the champion. There is no one in the room whose job it is to hand him a failure. The question not being asked is: what is the process by which we would decide, 18 months from now, that this was a mistake and cut our losses — and who is empowered to make that call?

**Strongest dissenting position:** The team has spent six months evaluating whether this is the right company to acquire; no one has spent six months evaluating whether this is the right time to make a $120M bet on integration execution at current management bandwidth.

---

## Quality Checklist

- The framing challenge in section 1 questions the structure of the decision, not just its conclusion — if it only pushes back on the answer without questioning the question, it is not doing the full job
- Section 2 argues the strongest available case against the consensus, not a strawman version — if the consensus would dismiss the argument easily, it is not strong enough
- Section 3 produces specific conditions, not generic risks — "market conditions could change" is not a condition; "if NRR drops below 90% in year one, the customer base thesis fails" is
- Section 4 names concrete changes to Monday's decisions — devil's advocate without actionable consequence is theater
- Section 5 identifies the uncomfortable question that the social dynamics of the deliberation have suppressed, not just a question that happens to be unanswered
- The closing one-sentence summary could be read aloud in the meeting without softening — if it would embarrass no one, it is too mild

---

## Limitations

- Devil's Advocate produces the strongest case against the consensus, not necessarily the correct case — the output should inform deliberation, not replace judgment
- The role is most valuable when the consensus is wrong; it is least costly when the consensus is right and survives challenge — either way, the quality of the final decision improves
- Assigning this role to an AI does not fully replicate the social and institutional value of assigning it to a person who must defend their position in real time and across subsequent meetings
- The prompt requires honest input — if the consensus is described in self-serving terms, the challenge will be correspondingly weaker; feed it the strongest version of the consensus, not a version designed to be defeated

---

## Compatible Modules

- `critique_loops/pre_mortem.md` — pre-mortem asks "how did this fail?" from a future vantage point; devil's advocate challenges whether the decision should be made at all; run devil's advocate before commitment, pre-mortem before execution, for full decision-to-launch coverage
- `analysis_modes/red_team_mode.md` — red team attacks the specific plan as a motivated adversary; devil's advocate challenges the consensus that produced the plan; use devil's advocate to pressure-test the decision, red team to pressure-test the implementation
- `critique_loops/adversarial_review.md` — adversarial review critiques a completed artifact; devil's advocate challenges the deliberation that produced it; they operate at different points in the process and on different objects
- `analysis_modes/contrarian_mode.md` — contrarian mode generates positions opposite to conventional wisdom as a thinking tool; devil's advocate is a structural role assigned within a specific deliberation; contrarian mode is for opening possibility space, devil's advocate is for hardening a specific decision before it locks
