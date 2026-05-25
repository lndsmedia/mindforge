# Jobs to be Done

**Category:** /problem_decomposition  
**One-Line Description:** Reframe a product or strategy problem in terms of the job the user is hiring it to do — not its features, category, or attributes.

---

## When to Use

- When defining a new product and you need to understand what problem it actually solves in the user's life
- When deciding which feature to build next and the debate is stuck in attribute comparisons ("we need X because competitors have it")
- When identifying the real competitive set — the substitutes users would reach for if your product didn't exist
- When conducting customer research and finding that interview questions are too feature-centric to produce actionable insight
- Before any "should we build X" decision, to verify that X advances a real user job rather than extending a product roadmap for its own sake

---

## When Not to Use

- When the product's job is genuinely just specification fulfillment — industrial commodity components, raw materials, or infrastructure where performance against explicit specs is the entire purchase decision
- When JTBD becomes performative: the job statement gets written but the actual user interviews are skipped, leaving the framework applied to assumptions rather than evidence
- For purely internal tools where there is no real "hiring" model — an internal CI pipeline or database migration script is not something a user consciously hires; forcing the metaphor produces confusion rather than insight

---

## Explanation

Jobs-to-be-Done is a framework developed by Clayton Christensen and colleagues at Harvard Business School through research in the 1990s and 2000s, articulated most fully in Christensen's work on innovation and later developed further by Bob Moesta and Chris Spiek. The core reframe: customers do not buy products — they hire products to get a job done in their lives. When the product stops doing that job well, they fire it.

The framework's most famous illustration is the milkshake study. A fast food chain wanted to improve milkshake sales. Traditional market research — surveying milkshake buyers about flavor, thickness, and price — produced incremental findings. Christensen's team instead asked: what job are these customers hiring the milkshake for? They observed that nearly half of all milkshakes were purchased before 9am by commuters buying alone. The job was not "enjoy a milkshake" — it was: survive a long, boring commute with one free hand, stay full until mid-morning, and do it without mess or distraction. The milkshake's real competitors were not other milkshakes. They were bananas, bagels, and granola bars. Once the job was clear, so were the right improvements (thicker, slower to consume, easier to hold) and the wrong ones (new flavors, lower price).

This is JTBD's central contribution: it surfaces the actual competitive set and the actual success conditions, both of which are invisible when a problem is framed in product-attribute terms.

The job statement format structures this: "When [situation], I want to [motivation], so I can [expected outcome]." Every job has three dimensions that should all be named: functional (what task is being accomplished), emotional (how the user wants to feel during or after), and social (how the user wants to appear to others). Products that address only the functional dimension leave emotional and social jobs open for competitors to fill.

The hiring/firing language is not metaphor for its own sake — it forces a shift in perspective from "what does our product do" to "what work is the user trying to get done." That shift regularly changes which competitors matter, which features are load-bearing, and what "success" means for the product.

For AI-assisted analysis, JTBD matters because most product and strategy problems arrive framed in product-attribute terms. An AI asked "should we add voice input?" without JTBD will optimize for feature logic. An AI asked the same question through JTBD first asks: what job is the product hired for, does voice input advance that job, and what would the user fire the product for if voice input were added poorly?

---

## Prompt Template

```text
You are a Jobs-to-be-Done analyst. Reframe the following product, feature, or initiative in terms of the job the user is hiring it to do — not its attributes, category, or competitive position.

Product, feature, or initiative to analyze: [DESCRIBE THE PRODUCT, FEATURE, OR STRATEGIC QUESTION]

Step 1 — Draft the Job Statement
Write a candidate job statement in the format:
"When [SITUATION — the context or trigger that creates the need], the user wants to [MOTIVATION — the underlying goal or progress they are trying to make], so they can [OUTCOME — what success looks like for them]."

Write 2–3 candidate job statements if the job is unclear. They should differ in scope or framing, not just wording.

Step 2 — Three Dimensions of the Job
For the most likely job statement, identify:
- Functional dimension: what task or process is the user trying to complete or advance?
- Emotional dimension: how does the user want to feel during or after doing this job? What anxiety or discomfort are they trying to reduce?
- Social dimension: how does the user want to be seen by others (peers, colleagues, family) as a result of getting this job done?

Step 3 — True Competitive Set
Given this job definition, who are the real competitors — including non-obvious substitutes?
List everything a user could "hire" to do the same job, including:
- Direct product competitors
- Analog or manual alternatives
- Workarounds the user has already built for themselves
- Doing nothing (and living with the unresolved job)

Step 4 — Hiring and Firing Conditions
- What causes a user to "hire" this product for this job? (What situation makes them reach for it?)
- What causes a user to "fire" it? (What failure mode causes them to switch to a substitute?)

Step 5 — Reframe the Original Problem
What does this job analysis change about the original question?
- Does it shift what success looks like?
- Does it reveal competitors that weren't being considered?
- Does it challenge the framing of [PRODUCT/FEATURE/INITIATIVE] as the right solution?
- What would you now ask or test that you wouldn't have asked before?
```

---

## Input Variables

| Variable | Description | Example |
|---|---|---|
| `DESCRIBE THE PRODUCT, FEATURE, OR STRATEGIC QUESTION` | The product, initiative, or decision to be analyzed through a JTBD lens | "An AI-powered calendar assistant that auto-schedules meetings" |
| `SITUATION` | The context or trigger state in which the user experiences the need | "In back-to-back meetings all morning" |
| `MOTIVATION` | The underlying goal or progress the user is trying to make | "Protect deep work time without manually managing every request" |
| `OUTCOME` | What a successful outcome looks like from the user's perspective | "Arrive at Friday with the week I intended, not the week others scheduled for me" |

---

## Example Input

We are building an AI calendar assistant that reads your existing calendar and automatically schedules new meeting requests into the best available slots. The product question is: what job is this actually hired for, and what does that mean for how we build it?

---

## Example Output

**Step 1 — Job Statements**

Candidate A: "When my inbox contains meeting requests and my calendar is fragmented, I want to protect my deep work time without manually negotiating every slot, so I can do the work I was actually hired to do."

Candidate B: "When I am overcommitted and everyone treats my calendar as a resource to consume, I want to feel in control of my own time without appearing uncooperative, so I can stay effective and keep professional relationships intact."

Candidate C: "When I am in a planning-heavy role and context-switching is destroying my output, I want to minimize scheduling overhead entirely, so I can spend cognitive energy on work, not logistics."

Most accurate job: Candidate B, because it names the emotional and social tension (control vs. appearing cooperative) that purely functional calendar tools miss. Candidate A is the job as the user would describe it to a product manager. Candidate B is the job as the user experiences it.

**Step 2 — Three Dimensions**

- Functional: Reduce the time and friction spent negotiating meeting placement and protecting blocks.
- Emotional: Reduce the anxiety of being at the mercy of other people's scheduling behavior. Feel like the week is intentional, not accidental.
- Social: Decline or redirect meeting requests without appearing difficult, territorial, or unhelpful. The product needs to do the "no" gracefully, not just efficiently.

**Step 3 — True Competitive Set**

Direct: Calendly, Reclaim.ai, Clockwise, Motion, Fantastical.
Non-obvious substitutes:
- The user's own manual blocking discipline ("I block Tuesdays and Thursdays myself")
- A trusted EA or chief-of-staff who manages calendar access
- The social norm of just not responding quickly to calendar invites (passive deferral)
- Turning off calendar sharing entirely
- Slack DM to preferred colleagues asking them to not book over focus blocks

The real competitor for many users is their own system of manual blocking — and they have already "hired" that system because it works well enough. The AI assistant has to be meaningfully better than a person's existing workaround, not just better than other AI tools.

**Step 4 — Hiring and Firing Conditions**

Hired when: The user's manual blocking system breaks down under volume, they get a new manager who schedules aggressively, or they start a role with much higher meeting demand than before.

Fired when: The assistant books a meeting the user would have declined for a reason the tool couldn't see (relationship context, energy state, the meeting's actual necessity); when it makes the user look unresponsive or avoidant to important stakeholders; when it adds its own friction (approval flows, configuration overhead) that exceeds the friction it saved.

**Step 5 — Reframe**

The job analysis changes the original question in three ways:

1. The success metric is not "fewer scheduling conflicts" — it is "user feels in control of their own week without damaging relationships." These are different products. The first optimizes slot-filling. The second requires understanding which meetings matter to the user's goals and which don't.

2. The competitive set now includes the user's own manual behavior, not just rival calendar tools. The product must be better than what the user already does, not just better than what competitors offer.

3. The social dimension (appearing cooperative while protecting time) is the hard design problem — and it's completely invisible in a feature-attributes framing. If the AI declines meetings bluntly or transparently, users will override it constantly. Building the social dimension into how the product communicates on the user's behalf is load-bearing functionality, not a polish item.

---

## Quality Checklist

- [ ] The job statement is written from the user's perspective, not the product's capabilities — it says what the user is trying to accomplish, not what the product does
- [ ] The situation in the job statement is specific enough to identify the trigger, not just the general domain ("during a high-meeting-load week" is better than "when using a calendar")
- [ ] All three dimensions are named — a job statement with only functional description is incomplete
- [ ] The competitive set includes non-obvious substitutes, not just named product competitors
- [ ] Hiring and firing conditions are concrete enough to design against — not "when they need it" or "when it fails"
- [ ] The reframe changes at least one assumption about the original problem — if nothing changed, the analysis was too shallow
- [ ] The job statement was tested against at least one real or hypothetical user scenario before being treated as validated

---

## Limitations

JTBD is easy to apply to your own assumptions and hard to validate without real interviews. A job statement written in a planning meeting reflects the team's model of the user, not the user's actual experience. The framework's value scales directly with the quality of evidence behind the job statement.

Users are often unreliable narrators of their own jobs. When asked "what job do you hire this for," users describe their conscious motivation — which is often the functional layer. The emotional and social dimensions usually emerge only from observation or from asking about switching decisions: "what made you start using it," "what would make you stop," "what did you use before, and why did you switch."

Job statements can be written at different scopes, and scope matters. "Get through a difficult workday" is technically a job that a calendar assistant can help with — but it is so broad that it provides no design guidance. The right scope is usually narrow enough to distinguish your product from five substitutes but broad enough to surface one non-obvious competitor. Finding that scope requires iteration.

JTBD should not be applied to every decision. For mature products with well-understood users, teams, and competitive sets, it may add ceremony without new insight. It is most valuable when a problem is being misframed — which is not always the case.

---

## Compatible Modules

- **`/frameworks/first_principles.md`** — JTBD and first principles share the same discipline: get to the atomic level before building up. First principles strips assumptions from a solution; JTBD strips assumptions from a problem framing. Run them in sequence when a product concept needs both its problem and its solution pressure-tested.
- **`/decision_models/startup_idea_scoring.md`** — Problem severity in the scoring model maps directly to job importance in JTBD. A job that is frequent, urgent, and unsatisfactorily served by current substitutes is a high-severity problem. Use JTBD to clarify what the problem actually is before scoring it.
- **`/problem_decomposition/issue_tree.md`** — An issue tree decomposes a problem into investigable branches. JTBD defines what the problem actually is before decomposition. Use JTBD first when the problem statement feels product-centric or feature-centric; then use the issue tree to structure investigation of the job's unmet dimensions.
- **`/analysis_modes/strategist_mode.md`** — Strategist Mode asks who the real competitors are and where the defensible position is. JTBD provides the inputs: the true competitive set and the job dimensions that the current market is serving poorly. Run JTBD to define the competitive landscape; run Strategist Mode to decide what to do about it.
