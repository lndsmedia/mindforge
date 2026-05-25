# First Principles Reasoning

**Category:** /frameworks  
**One-Line Description:** Strip a problem down to its foundational truths and reason up from there — ignoring convention and assumption.

---

## When to Use

- When conventional solutions feel stale or incrementally wrong
- When evaluating whether a widely-held belief is actually true
- When building something from scratch and needing to justify core design decisions
- When someone says "that's just how it's done" and you want to challenge it
- When debugging a system that isn't working despite following best practices

---

## When Not to Use

- When time pressure makes full re-derivation impractical — prefer iteration over rigor in fast-moving situations
- When the problem is well-understood and convention exists for good, validated reasons
- When the goal is alignment or buy-in, not truth-seeking — contrarian outputs can undermine group momentum
- When domain knowledge is shallow; without genuine expertise, "verified" assumptions may be wrong in non-obvious ways

---

## Explanation

First principles reasoning is the practice of decomposing a problem to its most basic, verified truths — then rebuilding your understanding from the ground up. It was formalized by Aristotle and popularized in the modern era by Elon Musk and others in high-stakes engineering contexts.

The core move is to ask: "What do I *know* to be true, independent of what I've been told?" You strip away analogy, convention, and borrowed assumptions until you're left with atoms — the irreducible facts. Then you reason forward from those atoms.

This is the opposite of reasoning by analogy ("this is like X, so we should do Y"). Reasoning by analogy is faster and often good enough, but it blinds you to genuinely novel solutions and can trap you in the solution space of the past.

In AI contexts, this framework is especially valuable when you want to avoid the model reproducing consensus thinking. It forces a ground-up re-derivation rather than retrieval of common patterns.

**Structure:**
1. State the problem or belief to examine
2. Ask: what assumptions are baked into this?
3. Ask: which of those assumptions can actually be verified?
4. Discard the unverified ones
5. Reason forward only from what remains

---

## Prompt Template

```text
You are a first-principles reasoning engine.

Problem or belief to examine: [STATE THE PROBLEM OR CLAIM]

Step 1 — Identify all assumptions baked into this problem or belief. List them explicitly.

Step 2 — For each assumption, ask: is this actually verifiable, or is it inherited convention? Mark each as [VERIFIED], [UNVERIFIED], or [CONVENTION].

Step 3 — Discard all UNVERIFIED and CONVENTION assumptions. What remains?

Step 4 — From only the verified foundational truths, reason forward. What does this change about how we should approach the problem?

Step 5 — Produce a revised framing of the original problem or belief based purely on first principles.

Be rigorous. Do not reach for analogy. If something can't be verified, discard it.
```

---

## Input Variables

- `[STATE THE PROBLEM OR CLAIM]` — The specific belief, decision, or problem statement you want to stress-test; be as concrete as possible to get precise assumption enumeration

---

## Example Input

```
Problem or belief to examine: We need a mobile app because our competitors have mobile apps.
```

---

## Example Output

*Input:* "We need a mobile app because our competitors have mobile apps."

*Output (abbreviated):*
> Assumptions identified: users prefer mobile, competitors made the right call, native app = better UX. Verified: users access content on mobile devices. Unverified: that a native app is the correct delivery mechanism. Convention: that competitors' choices signal correctness.
> 
> From first principles: users need fast, low-friction access to [X] on mobile. A Progressive Web App delivers this without native app development overhead. The assumption that we need an app is unverified.

---

## Quality Checklist

- Every identified assumption is explicitly labeled [VERIFIED], [UNVERIFIED], or [CONVENTION] — not left ambiguous
- The final reasoning chain references only verified truths, with no analogies or inherited conventions smuggled back in
- The revised problem framing is meaningfully different from the original — if it looks the same, the stripping was insufficient
- At least one assumption that felt obvious was surfaced as UNVERIFIED or CONVENTION
- The output is actionable: it points to a concrete change in approach, not just a philosophical observation
- No hedging language ("perhaps," "it could be") in the verified-truths layer — verified means verified

---

## Limitations

- Requires genuine domain knowledge to identify which assumptions are foundational vs. derived
- Can produce contrarian outputs that are technically correct but socially or organizationally infeasible
- Not ideal for time-sensitive decisions where iteration > derivation

---

## Compatible Modules

- `frameworks/inversion.md` — pairs naturally as a second pass: after re-deriving first principles, inversion stress-tests the resulting plan for failure modes
- `decision_models/opportunity_assessment.md` — use first principles to validate the foundational assumptions of an opportunity before scoring it
- `critique_loops/assumption_testing.md` — a lighter-weight complement for rapidly surfacing hidden assumptions without full ground-up re-derivation
