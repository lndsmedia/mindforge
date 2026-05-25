# Security Policy

MindForge ships only Markdown documents — no executable code, no runtime, no dependencies. The security surface is therefore narrower than most repositories, but not zero.

## What's in scope

**Prompt-injection vulnerabilities in module templates.** If a module's prompt template, when filled with adversarial input, would predictably steer an AI system into producing harmful, deceptive, or unsafe output, that is a reportable issue. Examples:

- A template that strips safety framing when an attacker controls a `[BRACKET]` variable
- A template that, when combined with a specific module chain, jailbreaks a downstream guardrail
- A template that causes a model to output content used to harm third parties (e.g., generating targeted misinformation from a research prompt)

**Cross-module composition risks.** If composing two modules in a documented workflow produces a meaningfully different and worse safety profile than either alone, that's also in scope.

## What's out of scope

- **Runtime vulnerabilities in the AI provider you use.** If Claude, ChatGPT, Gemini, or any other model behaves unsafely when given a MindForge prompt, report that to the provider, not here.
- **The `tools/validate_modules.*` scripts** — they only read local files. If you find an actual vulnerability in them, do report it, but the surface is small.
- **General complaints about an AI's output quality.** Open a regular issue using the `[Bug]` template instead.

## How to report

Email **security@your-domain.example** (replace with your actual contact). Please include:

1. The module(s) affected, with file paths
2. A reproducible prompt and the model(s) you tested against
3. The unsafe output produced
4. Your suggested fix, if any

We follow a **90-day responsible disclosure window**. We aim to acknowledge reports within 72 hours and to publish a fix or document a mitigation within 90 days. If you intend to publish your finding, please coordinate the disclosure date with us.

## Acknowledgement

Reporters who identify legitimate prompt-injection or composition issues will be credited in the relevant CHANGELOG entry unless they request anonymity.
