---
name: idea-counsel
description: Use when you have a problem to think through and want perspectives from multiple distinct lenses simultaneously — dispatches all seven idea-counsel panels in parallel after a quick sharpening step
---

# Idea Counsel (Combined)

## Overview

Dispatches all seven idea-counsel panels in parallel — users, visionaries, product-craft, contrarians, outsiders, investors, and engineers — after a lightweight sharpening step. Each panel runs independently and returns perspectives in character. Results are consolidated into a synthesis of top approaches.

Use individual variants (`idea-counsel-visionaries`, `idea-counsel-contrarians`, etc.) when you want a specific lens only.

## Workflow

```dot
digraph idea_counsel {
  rankdir=TB;
  "Receive problem statement" -> "Sharpening step (≤2 questions)";
  "Sharpening step (≤2 questions)" -> "Present all 6 panels";
  "Present all 7 panels" -> "Ask: add, remove, adjust?";
  "Ask: add, remove, adjust?" -> "Dispatch all 7 in parallel (run_in_background)";
  "Dispatch all 6 in parallel (run_in_background)" -> "As each completes: surface headline insight";
  "As each completes: surface headline insight" -> "All done?";
  "All done?" -> "As each completes: surface headline insight" [label="no"];
  "All done?" -> "Compile synthesis" [label="yes"];
  "Compile synthesis" -> "Present perspectives + synthesis";
}
```

## Step 1: Sharpening (≤2 Questions)

Ask ONLY what's missing from the problem statement. Skip any question the user already answered.

1. **"Who are your users / who does this affect?"** — feeds the users panel persona construction
2. **"What's the main constraint — time, resources, market timing, something else?"** — helps all panels calibrate

Max 2 questions. No exceptions. If the problem statement answers both, skip straight to Step 2.

## Step 2: Present Panels & Customize

Present the default panel for each variant (see individual skill files). Ask once: **"Add, remove, or adjust any panel members before I dispatch?"**

One consolidated customization step — not per-variant.

## Step 3: Dispatch All 7 in Parallel

Use `run_in_background: true` for all agents. All 7 fire in a single message block.

```
Agent(description="Users panel", subagent_type="general-purpose", run_in_background=true, prompt="...")
Agent(description="Visionaries panel", subagent_type="general-purpose", run_in_background=true, prompt="...")
Agent(description="Product-craft panel", subagent_type="general-purpose", run_in_background=true, prompt="...")
Agent(description="Contrarians panel", subagent_type="general-purpose", run_in_background=true, prompt="...")
Agent(description="Outsiders panel", subagent_type="general-purpose", run_in_background=true, prompt="...")
Agent(description="Investors panel", subagent_type="general-purpose", run_in_background=true, prompt="...")
Agent(description="Engineers panel", subagent_type="general-purpose", run_in_background=true, prompt="...")
```

As each completes, surface the single most striking thing that panel said — don't wait for all 7.

**Note on engineers + feasibility:** The engineers panel assesses constraints on the *problem*, not on a specific direction — so it can run in parallel with the others. In the synthesis step, explicitly reconcile any engineer-flagged constraint against approaches the other panels proposed. If a visionary or product-craft suggestion conflicts with an engineer constraint, flag it directly: "This approach is promising but engineers flagged [X] — worth verifying before committing."

## Step 4: Synthesis

After all panels complete, compile:

```markdown
## Idea Counsel: [Problem]

### Perspectives

#### Users
[Full panel response]

#### Visionaries
[Full panel response]

#### Product Craft
[Full panel response]

#### Contrarians
[Full panel response]

#### Outsiders
[Full panel response]

#### Investors
[Full panel response]

---

### Synthesis

**Where they converged**
- [Approach X] — backed by [panels that pointed here]
- [Approach Y] — backed by [panels that pointed here]

**Where they diverged**
- [Tension]: [Panel A] says X, [Panel B] says Y — worth exploring both

**Top approaches to consider**

| # | Approach | Backed by | Trade-off |
|---|----------|-----------|-----------|
| 1 | ...      | ...       | ...       |
| 2 | ...      | ...       | ...       |
| 3 | ...      | ...       | ...       |

**Starting point** — which approach to try first and why
```

**Cross-panel convergence is the key signal.** When a visionary AND a contrarian both point the same direction, that's strong. When they split, name the tension explicitly.

## Common Mistakes

- **Asking more than 2 sharpening questions** — friction kills the workflow; trust the panels to handle ambiguity
- **Presenting one panel at a time** — all 6 dispatch in parallel in a single message block
- **Waiting until all panels complete to surface insights** — drip insights as each one finishes
- **Per-variant customization prompts** — one consolidated "add/remove/adjust?" before dispatch
- **Synthesis without naming convergence** — the table alone isn't enough; highlight which panels agreed
