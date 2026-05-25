# Signal vs Noise

**Category:** /mental_models

**One-Line Description:** Before explaining why a metric moved, first establish that it moved beyond what random variation would produce.

---

## When to Use

- When interpreting a change in a business, product, or operational metric — before commissioning an investigation or changing course
- When reviewing A/B test results, especially from experiments with small sample sizes or short run times
- When analyzing a time series for patterns, trends, or anomalies
- Before launching any "why did X happen" inquiry — signal/noise is the prior question that determines whether the inquiry is warranted
- When evaluating a single data point produced by an AI output or an automated system that claims to have detected a pattern

---

## When Not to Use

- When the movement is unambiguously outside any reasonable noise range and the operational context demands immediate response — do not let statistical caution delay action on a genuine emergency
- When the cost of treating real signal as noise (type II error) substantially outweighs the cost of treating noise as signal (type I error); the threshold is a judgment call that depends on asymmetry of consequences, not a fixed rule
- In domains where the statistical prerequisites for formal noise estimation do not exist — no baseline, no historical distribution, no reference class — and where the decision framework must fall back on qualitative judgment alone

---

## Explanation

Walter Shewhart, working at Bell Labs in the 1920s, made the observation that defines this mental model: every process has a natural range of variation. Some outputs will be higher, some lower — not because anything changed, but because randomness is intrinsic to any system operating in the real world. Shewhart called movements within that natural range "common cause variation." Movements outside it — the ones that actually warrant investigation — he called "special cause variation." The entire discipline of statistical process control rests on this distinction.

The practical consequence is stark: most metric movements are noise. A weekly active user count that fluctuates 2–4% week over week is not telling you anything. A conversion rate that moves from 3.1% to 2.9% in a given week is not a signal. A time series that "trends upward" over six data points after a product change may be doing exactly what it would have done anyway. Acting on these movements as if they were signals — staffing meetings, launching investigations, revising strategy — is a form of work that produces nothing except the false impression of rigorous data use.

Why do we see patterns in noise? Human cognition is a pattern-detection engine, and it is calibrated for an ancestral environment where false positives (detecting a predator that wasn't there) were cheap and false negatives (missing a predator that was) were fatal. That asymmetry no longer holds in most analytical contexts, but the hardware hasn't changed. We will reliably see faces in static, trends in random walks, and meaningful shifts in the ordinary fluctuations of any metric we watch closely enough. The longer you observe a system, the more spurious patterns you will accumulate.

The costs of noise-as-signal are diffuse and compounding. Teams chase metric movements that resolve on their own, creating a false causal story about what they "fixed." A/B tests with underpowered samples produce winner declarations that are statistical artifacts. "Data-driven" cultures anchor decisions to random variation and call it evidence. AI systems asked to explain why a metric moved will produce confident, plausible causal narratives for patterns that are pure noise — not because the model is malfunctioning, but because explanation is what language models do, and the question presupposes there was something to explain.

The practical tool set is not complicated. Control charts define the expected range of variation using historical data — a movement outside three standard deviations is worth investigating; a movement inside the band is not. Confidence intervals quantify the precision of an estimate. Statistical power calculations establish how large a sample must be before an A/B test result is worth believing. The prior question — would this movement be unusual given normal variation? — can often be answered with a rough calculation rather than a formal analysis. Discipline here is not about statistical sophistication; it is about asking the question before interpreting the movement.

In AI contexts, this has a specific and underappreciated application. When an LLM is asked "why did conversion drop last week?", it will not first ask whether the drop was real. It will produce an explanation. Explicit signal/noise prompting forces the prior question into the workflow — was there even something to explain? — and prevents the model from applying its considerable narrative-generation capability to the task of making noise sound meaningful.

---

## Prompt Template

```text
You are a signal/noise analysis engine. Before explaining any movement or pattern, you first establish whether the movement constitutes genuine signal or falls within expected random variation.

Observed movement or pattern: [DESCRIBE THE METRIC, THE OBSERVED VALUE, AND THE DIRECTION/MAGNITUDE OF CHANGE — e.g., "weekly active users dropped from 84,200 to 81,700, a 3% decline, in the most recent 7-day period"]

Normal range of variation: [CHARACTERIZE THE HISTORICAL BASELINE — e.g., "over the prior 12 weeks, week-over-week WAU changes have ranged from −4.1% to +4.8%, with a standard deviation of approximately 2.2 percentage points"; if unknown, state that explicitly]

Step 1 — Noise floor assessment
Compare the observed movement to the historical range of variation. Is the observed change:
- [INSIDE NORMAL RANGE]: falls within the expected variation; likely noise
- [BORDERLINE]: near the edge of the historical range; warrants monitoring but not action
- [OUTSIDE NORMAL RANGE]: exceeds the expected variation by a meaningful margin; warrants investigation

State which category applies and show the comparison explicitly.

Step 2 — Signal/noise determination
If [INSIDE NORMAL RANGE]: stop here. State that this movement is likely noise, does not warrant causal investigation, and should be monitored over a longer window before any action is taken. Do not generate explanations for the movement.

If [BORDERLINE or OUTSIDE NORMAL RANGE]: proceed to Step 3.

Step 3 — Candidate causes (only if genuine signal is established)
Now that a genuine movement has been established, enumerate possible causes. For each candidate cause:
- Describe the mechanism by which it would produce the observed movement
- Assess the evidence that supports or contradicts it
- Rate its plausibility: [HIGH / MEDIUM / LOW]

Step 4 — Investigation priority
Rank the candidate causes by plausibility. Identify the fastest, cheapest data check that would confirm or eliminate the top-ranked cause.

Step 5 — Confidence statement
State your confidence in the signal interpretation: [LOW / MEDIUM / HIGH]. Justify in one sentence. Flag any condition (e.g., sample size, measurement window, data quality) that would change the determination.
```

---

## Input Variables

- `[DESCRIBE THE METRIC, THE OBSERVED VALUE, AND THE DIRECTION/MAGNITUDE OF CHANGE]` — Be precise: name the metric, state the before and after values with units, specify the time window, and note any segmentation (e.g., platform, cohort, geography). Vague descriptions ("engagement seemed to drop") cannot be compared to a noise floor.
- `[CHARACTERIZE THE HISTORICAL BASELINE]` — The expected range of variation: ideally a standard deviation or percentile range from a meaningful historical window (8–16 comparable periods). If this data is genuinely unavailable, state so — the analysis changes, but the prior question (was this real?) does not go away.

---

## Example Input

```
Observed movement: Weekly active users dropped 3% last week, from 41,400 to 40,200. The drop occurred across all platforms.

Normal range of variation: Over the prior 16 weeks, week-over-week WAU changes have ranged from −4.8% to +5.1%. The standard deviation of weekly changes is approximately 2.4 percentage points. The largest single-week decline in that period was −4.8%.
```

---

## Example Output

**Step 1 — Noise floor assessment**

The observed change is −3.0 percentage points. The historical standard deviation is 2.4 percentage points, placing this movement at approximately 1.25 standard deviations below the mean of weekly changes. The historical range includes movements as large as −4.8%. The observed decline falls inside the normal range of variation.

**Step 2 — Signal/noise determination: INSIDE NORMAL RANGE**

This movement is likely noise. A 3% week-over-week WAU decline is within the range of variation this metric has exhibited over the prior 16 weeks without any known causal event. No causal investigation is warranted at this time.

Recommendation: monitor the metric over the next 2–3 weeks. If the decline sustains or accelerates past the −4.8% historical floor, rerun this analysis with updated data. Do not commission a root cause investigation on a single week's data that falls inside the expected range.

**Confidence:** HIGH. The historical baseline is robust (16 weeks), the movement is well inside the range, and no known external event coincided with the observed week. The main condition that would change this determination: evidence that the historical baseline was itself contaminated by a sustained underlying decline that masked true signal.

---

## Quality Checklist

- [ ] The noise floor was estimated from a historical baseline before any causal explanation was attempted
- [ ] The comparison to baseline is explicit and quantitative — not a vague claim that "the movement seems normal"
- [ ] If the movement falls inside the normal range, no causal explanation was generated (producing explanations for noise is the failure mode this module exists to prevent)
- [ ] The historical window used for the baseline is long enough to be meaningful — fewer than 6–8 comparable periods is insufficient for most metrics
- [ ] The confidence statement identifies specific conditions that would change the signal/noise determination
- [ ] Sample size adequacy was considered when the observation involves a proportion or rate (e.g., conversion rate) rather than a count

---

## Limitations

- Requires a historical baseline to function; the module cannot establish a noise floor when the metric is new, the measurement methodology recently changed, or the historical data is unavailable. In these cases the framework becomes qualitative and loses its primary value.
- Can be misused to dismiss genuine early signals. A movement inside the historical range is more likely to be noise, but it is not certainly noise — in particular, sustained small movements in the same direction across multiple periods may constitute signal even when no single week crosses the threshold. Apply across time windows, not just to individual data points.
- The signal/noise threshold is itself a judgment call that depends on context. A 2-sigma threshold is conventional; a 1-sigma threshold might be appropriate when early detection is critical; a 3-sigma threshold when false positives are costly. The choice of threshold encodes a decision about error tolerance that the framework does not make automatically.
- Does not solve the multiple comparisons problem. If you monitor 50 metrics and apply a 2-sigma threshold to each, you will generate approximately 2–3 spurious "signals" per observation period by chance alone. Dashboards that surface the top movers of the week are particularly prone to this; the framework should be applied with awareness that the investigation trigger itself may be noise.
- Historical variation is not a permanent property of a metric — external structural changes (platform shifts, competitor actions, seasonality) can change what "normal variation" looks like. Baselines need to be periodically recalibrated.

---

## Compatible Modules

- `frameworks/probabilistic_reasoning.md` — Provides the Bayesian scaffolding for signal/noise reasoning; use to formalize the prior probability that any observed movement is genuine signal given the known base rate of real events in this metric
- `mental_models/base_rate_neglect.md` — The complementary failure mode: just as signal/noise guards against over-interpreting random movement, base rate neglect addresses the tendency to weight vivid evidence over the prior probability that something meaningful happened at all; apply together when a compelling narrative is competing with a weak signal
- `problem_decomposition/root_cause_analysis.md` — Should only be deployed after signal/noise analysis has established that a genuine movement exists; running RCA on noise produces confident false explanations; this pairing enforces the correct sequencing
- `critique_loops/hallucination_detection.md` — AI outputs asked to explain metric movements without a prior signal/noise check will generate plausible causal narratives for noise; use hallucination detection to audit whether a model's causal explanation presupposes signal that was never established
