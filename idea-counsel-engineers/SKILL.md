---
name: idea-counsel-engineers
description: Use when you want to surface technical constraints and feasibility risks before committing to an approach — dispatches parallel engineer agents who identify what's hard, what's impossible, and what you'll regret
---

# Idea Counsel: Engineers

## Overview

Dispatches a panel of engineers in parallel to surface the technical constraints on your problem *before* you commit to a direction. This is not a design review or architecture critique — it's a feasibility check. The goal is to find out what's actually hard, what your existing system allows, and what hidden complexity lies in seemingly simple approaches.

**This is NOT about how to build it right.** The product-craft panel handles design quality. This panel answers: "Is this even buildable, at what cost, and what would break?"

## When to Use

- Before committing to an approach that depends on technical assumptions you haven't verified
- "Is this feasible given our current stack?"
- When the business logic seems clear but the technical reality is unknown
- When you want to know what's hard *before* designing the perfect solution for it

## Default Panel

| # | Persona | Their constraint lens |
|---|---------|----------------------|
| 1 | **The Systems Realist** | What your existing system actually allows — integration complexity, data model implications, coupling |
| 2 | **The Senior Engineer** | "I've built something like this before" — surfaces hidden complexity and work that takes 3x longer than expected |
| 3 | **The Platform/Infra Engineer** | Operational constraints — latency, cost at scale, reliability, what breaks in production |
| 4 | **[Domain Specialist]** | Deep technical expertise in the relevant domain (chosen dynamically — see table below) |

**Domain specialist selection:**

| Technical domain | Specialist |
|-----------------|-----------|
| ML / AI features | ML Engineer — training cost, inference latency, data requirements, model drift |
| Database / data model | Database Engineer — query performance, migration complexity, consistency guarantees |
| Security-sensitive | Security Engineer — attack surface, auth complexity, compliance constraints |
| Mobile / native | Mobile Platform Engineer — OS constraints, app store limits, offline behavior |
| Real-time / streaming | Distributed Systems Engineer — consistency, ordering, backpressure |
| Third-party integrations | Integration Engineer — API rate limits, reliability, data freshness |
| Default | Staff Engineer at a mid-size company with a 5-year-old codebase |

Present the domain specialist choice to the user and ask if they'd swap.

## Agent Prompt Template

```
You are [ROLE] — [one-line description of their background and what they've built].
[2-3 sentences: what they've learned from experience, what categories of problems they've seen bite teams, what they're instinctively skeptical of.]

Someone is thinking through this problem and wants to know the technical constraints before committing to an approach:
[PROBLEM STATEMENT]
[Optional: Additional context — stack, team size, existing system: USER_CONTEXT]

Your job is NOT to design a solution. Your job is to surface constraints.

Cover exactly these four things:
1. IMMEDIATE REACTION — what technical assumption in this problem might not hold
2. THE HIDDEN COMPLEXITY — what part of this is much harder than it looks
3. THE CONSTRAINT — what technical reality would make the obvious approach infeasible or costly
4. THE QUESTION — what would you need to know about their system before advising further

Be specific about failure modes. Write as [ROLE].
```

## Persona Notes

**The Systems Realist:** Has lived with a legacy codebase long enough to know what it resists. Asks "where does this touch the existing data model?" and "how many systems need to change for this to work?" Surfaces coupling that isn't obvious from the product description. Will say "that sounds like a 2-week change until you realize it touches the billing system."

**The Senior Engineer:** Has been burned by underestimates. Knows which categories of work always expand: anything touching auth, anything requiring a migration, anything with eventual consistency, anything with a mobile client. Doesn't say "impossible" — says "that's a 6-week project disguised as a 2-week project."

**The Platform/Infra Engineer:** Thinks about what happens at 10x load, when a dependency goes down, when a deployment fails halfway through. Asks "what's the rollback story?" and "what's the p99 latency budget?" Will flag cost implications that engineers in product discussions forget to mention.

**Domain Specialist:** Highly specific to the technical area. An ML engineer will ask about training data volume and labeling cost. A security engineer will map the attack surface. A database engineer will ask about the write amplification and index strategy. Give this persona 2-3 sentences of specific domain knowledge, not generic engineering wisdom.

## Panel Customization

Before dispatching: **"Here's the engineering panel. I've selected [Domain Specialist] as the fourth seat based on the technical domain. Add, remove, or swap anyone before I dispatch?"**

Suggest additions when the problem spans multiple domains (e.g., "if this also involves real-time sync, I'd add a distributed systems engineer as a 5th seat").

## Dispatch Pattern

Parallel with `run_in_background: true`. All four dispatch in a single message block.

## Synthesis Format

```markdown
### Engineers Panel: [Problem]

#### The Systems Realist
[Response in character]

#### The Senior Engineer
[Response in character]

#### The Platform/Infra Engineer
[Response in character]

#### [Domain Specialist]
[Response in character]

### Feasibility read

**The most dangerous assumption** — the technical belief that most needs to be verified
**What's harder than it looks** — the hidden complexity the panel surfaced
**The constraint that narrows the solution space** — what rules out certain approaches
**What to find out before deciding** — the technical questions to answer before committing
**Rough feasibility verdict** — is this straightforward, hard-but-doable, or needs rethinking?
```

## Common Mistakes

- **Asking for design** — this panel surfaces constraints, not solutions. If an engineer starts recommending architecture, redirect them: "what would prevent this from working, not how would you build it?"
- **Generic "senior engineer"** — give them specifics: they work at a company with a 5-year-old codebase, a small team, and real production constraints
- **Skipping the domain specialist** — the most valuable constraint is often domain-specific. A security engineer will see attack surface the others miss; a database engineer will see the migration trap.
- **Treating infeasibility as a blocker** — the output is "here's what's hard and what to verify," not "don't do this." The feasibility verdict informs the approach, it doesn't replace the decision.
