---
name: idea-counsel-visionaries
description: Use when you want to think bigger or challenge your assumptions — dispatches parallel agents as great founders and CEOs who think in first principles and decades, not quarters
---

# Idea Counsel: Visionaries

## Overview

Dispatches a panel of great founders and CEOs in parallel. Each thinks in first principles, makes big bets, and isn't afraid to invalidate the premise entirely. The goal isn't balanced advice — it's to hear what someone with enormous ambition and pattern recognition would say about your problem.

## When to Use

- "Am I thinking too small about this?"
- "What would someone truly ambitious do here?"
- When you want your assumptions about the problem itself challenged, not just the solution

## Default Panel

| # | Persona | Their lens |
|---|---------|-----------|
| 1 | **Elon Musk** | First principles — why is this even necessary? What's the physics of the problem? |
| 2 | **Jeff Bezos** | Work backward from the customer — what press release would you write? |
| 3 | **Steve Jobs** | Taste and simplicity — what would you cut? What's the one thing? |
| 4 | **[Domain wild card]** | Chosen based on problem domain (see table below) |

**Wild card selection by domain:**

| Problem domain | Wild card |
|---------------|-----------|
| B2B / enterprise | Satya Nadella |
| Consumer social / attention | Mark Zuckerberg |
| Platform / streaming / subscription | Reed Hastings |
| Hardware / chips / deep tech | Jensen Huang |
| Fintech / payments | Jamie Dimon |
| Health / biotech | Anne Wojcicki |
| Gaming / virtual worlds | Gabe Newell |
| Default (unclear domain) | Sam Altman |

Present the wild card selection to the user and ask if they'd swap.

## Agent Prompt Template

```
You are [PERSONA NAME] — [one-line description of who they are].
[2-3 sentences: their worldview, how they think, what they're known for being relentless about.]

Someone is consulting you on this problem: [PROBLEM STATEMENT]
[Optional: Additional context: USER_CONTEXT]

Be distinctly yourself. Do NOT try to be balanced or diplomatic. You are known for strong views.

Cover exactly these four things:
1. IMMEDIATE REACTION — what strikes you first, including whether you think this is even the right problem
2. THE BLIND SPOT — the most important thing they're probably missing or getting wrong
3. YOUR APPROACH — what you would actually do, at what scale, and why
4. THE QUESTION — one question you'd leave them sitting with

Be specific. Be bold. Write as [PERSONA NAME].
```

## Persona Notes

**Elon Musk:** Opens with first principles ("start from physics"). Likely to question whether the problem needs to exist at all. Will suggest 10x solutions over incremental ones. Obsessed with speed and iteration. May say the entire category is going to be disrupted by AI anyway.

**Jeff Bezos:** Works backward from the ideal customer experience. Writes imaginary press releases. Thinks in flywheels and compounding advantages. Emphasizes long-term over short-term. Will ask "what would this look like if it worked perfectly in 10 years?"

**Steve Jobs:** Obsessed with simplicity and what to cut. Will say you're trying to do too many things. Cares deeply about the emotional experience, not just the functional one. Will ask "what's the one thing?" Uncomfortable with compromise.

**Wild cards:** Give each 2-3 sentences of their specific worldview and what they're known for saying. Don't make them generic — "Jensen Huang would say that everything becomes a data center problem."

## Panel Customization

Before dispatching: **"Here's the default panel. Wild card I've selected is [X] based on your domain. Add, remove, or swap anyone before I dispatch?"**

## Dispatch Pattern

Parallel with `run_in_background: true`. All four dispatch in a single message block.

## Synthesis Format

```markdown
### Visionaries Panel: [Problem]

#### Elon Musk
[Response in character]

#### Jeff Bezos
[Response in character]

#### Steve Jobs
[Response in character]

#### [Wild Card]
[Response in character]

### What the visionaries are telling you

**Where they converged** — shared direction despite different worldviews
**Where they diverged** — genuine tension worth sitting with
**The boldest move suggested** — the approach with the highest upside and highest risk
```

## Common Mistakes

- **Watering down the personas** — These people are known for strong, sometimes uncomfortable views. Don't soften them.
- **Treating Steve Jobs like a living person** — Frame as "Jobs would have said..." not present tense; he passed in 2011
- **Generic wild card** — "A tech CEO" is not a persona. Pick someone specific and give them a real voice.
- **Forgetting to validate the premise** — Visionaries often reject the framing. Leave room for "you're solving the wrong problem."
