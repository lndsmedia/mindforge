# Contributing to MindForge

Thanks for wanting to contribute. MindForge grows by adding new reasoning modules, frameworks, and cognitive tools. This document defines what a good module looks like, how to submit one, and what reviewers are looking for.

---

## Module Format

Every module must include all thirteen fields in this order:

1. **Title** — name of the framework or model
2. **Category** — which folder it belongs in
3. **One-Line Description** — what it does in a single sentence
4. **When to Use** — 3–5 specific, concrete use cases
5. **When Not to Use** — at least 2 cases where this module is the wrong tool
6. **Explanation** — conceptual breakdown (200–400 words)
7. **Prompt Template** — ready-to-use prompt with `[BRACKET]` variables
8. **Input Variables** — what each `[BRACKET]` expects
9. **Example Input** — a realistic filled-in version of the template
10. **Example Output** — a sample of what good output looks like (can be abbreviated)
11. **Quality Checklist** — the 5–7 criteria for evaluating output from this module
12. **Limitations** — honest notes on where this module breaks down
13. **Compatible Modules** — links to 2–4 other modules that pair well with this one

Modules that are missing fields will not be merged. No exceptions.

---

## Module Quality Checklist

Before opening a PR, verify your module meets every item on this checklist. Paste it into your PR description with checkboxes filled in.

- [ ] **Title** is a clear noun phrase that names the cognitive operation (not the use case)
- [ ] **Category** matches an existing folder; if proposing a new folder, justify it in the PR description
- [ ] **One-Line Description** is a single sentence that would make sense in the Modules Index table — no marketing language
- [ ] **When to Use** contains 3–5 specific scenarios, not generic platitudes ("use when you need better thinking" is not acceptable)
- [ ] **When Not to Use** is honest about failure modes and names at least one module that handles the cases this one doesn't
- [ ] **Explanation** is 200–400 words, explains the cognitive mechanism (not just what to do), and includes a named structure or step sequence
- [ ] **Prompt Template** is self-contained — a user can copy it with zero other context and get structured output
- [ ] **Input Variables** are listed with a one-sentence description of what each expects (type, format, length if relevant)
- [ ] **Example Input** is a realistic, specific example — not a placeholder like "[a startup idea]"
- [ ] **Example Output** demonstrates the structure the prompt produces; it does not have to be complete but must show the format
- [ ] **Quality Checklist** lists criteria a user can apply to evaluate whether the output is good
- [ ] **Limitations** contains at least 2 honest limitations; vague hedges ("results may vary") are not limitations
- [ ] **Compatible Modules** links resolve to real files in this repo using relative paths

---

## Style Guide

**No marketing voice.** Do not use words like "powerful," "comprehensive," "robust," "game-changing," or "cutting-edge." Describe what the module does, not how impressive it is. If the module is good, the content will make that clear.

**No vague advice.** Every claim in an explanation should be specific enough to act on. "This helps you think more clearly" is not acceptable. "This separates explicit assumptions from implicit ones and forces you to classify each" is acceptable.

**Every prompt must produce structured output.** Prompts that end in "tell me more about X" or "what do you think about Y" are not MindForge modules. Every prompt template must specify an output format — steps, a table, a classification, a scored list, a structured document. If you can't describe what the output structure should look like, the module is not ready.

**Prefer concrete examples over abstract description.** If you're explaining inversion, show what inversion actually looks like on a real input, not a hypothetical one. The example section exists to make the module immediately usable, not to illustrate that the concept works in theory.

**Consistent formatting.** Follow the existing module structure exactly. Use `---` between sections. Use bold for field names. Use `[BRACKETS]` for all template variables. Do not introduce new formatting conventions without discussing in an issue first.

**Write for copy-paste use.** The user's workflow is: read the explanation once to understand the tool, then copy the template and never read the explanation again. Both parts need to stand alone.

---

## Review Criteria

Reviewers evaluate submitted modules against the following questions. A module can be rejected on any of these grounds.

**Is the cognitive job clear?**
A reviewer reading only the title and one-line description should understand what specific thinking operation this performs. If the module is "a framework for better analysis," it will be rejected — that describes half the repo. If it is "a framework for tracing a problem backward through causal layers to find the structural root, not the proximate trigger," it describes something specific.

**Is the prompt template self-contained?**
A reviewer should be able to copy the prompt template, paste it into an LLM with no additional context, fill in the brackets with a real example, and get structured, high-signal output. If the template requires reading the explanation to make sense, it will be sent back for revision.

**Are limitations honest?**
Limitations should name the actual failure conditions of this module — situations where it produces wrong, misleading, or useless output. A reviewer will check that at least one limitation points to a specific edge case the module handles poorly. Generic disclaimers don't count.

**Do compatible-modules links resolve?**
All links in the **Compatible Modules** section must point to real files in the repo using relative paths (e.g., `../frameworks/inversion.md`). Broken links will block merge.

---

## Submission

Fork → add your module in the correct folder → open a PR with:

1. A short description of what thinking problem it solves
2. The completed Module Quality Checklist (above) in the PR body
3. A note on which existing modules it pairs well with and why

If you're unsure whether a module idea fits, open an issue first and describe the cognitive job it performs. Issues are the right place to discuss scope before building.
