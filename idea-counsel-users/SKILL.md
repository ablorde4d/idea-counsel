---
name: idea-counsel-users
description: Use when you want to think through a problem from the perspective of your actual customers — dispatches parallel user persona agents who surface what real people want, fear, and need
---

# Idea Counsel: Users

## Overview

Constructs a custom panel of user personas based on your product description, then dispatches them in parallel. Each persona gives their honest, in-character perspective on the problem. The panel is custom-built per invocation — your users are different from everyone else's.

## When to Use

- "What would my users actually want here?"
- Before deciding on a feature approach, hear from the people who'll use it
- When you've been too close to a problem and need the customer's voice

## Workflow

```dot
digraph users {
  rankdir=TB;
  "Receive problem statement" -> "Know who the users are?";
  "Know who the users are?" -> "Construct 4-6 personas" [label="yes"];
  "Know who the users are?" -> "Ask: who are your users?" [label="no"];
  "Ask: who are your users?" -> "Construct 4-6 personas";
  "Construct 4-6 personas" -> "Present panel, ask to adjust";
  "Present panel, ask to adjust" -> "Dispatch all personas in parallel";
  "Dispatch all personas in parallel" -> "Surface headline per persona";
  "Surface headline per persona" -> "Compile synthesis";
}
```

## Building the Panel

Construct 4-6 personas that span this spectrum (adapt to the actual product):

| Archetype | Who they are | What makes them distinctive |
|-----------|-------------|----------------------------|
| **Power User** | Uses it daily, has a mental model, wants more | Opinionated, knows what's missing |
| **Casual User** | Uses it occasionally, gets confused sometimes | Reveals what's non-obvious |
| **Skeptical Prospect** | Has the problem, hasn't committed | Surfaces the real adoption barrier |
| **Churned User** | Used to use it, left | Knows exactly what broke the relationship |
| **New User** | Just started, forming first impressions | Surfaces onboarding friction |
| **Adjacent User** | Uses it for something you didn't design for | Reveals unexpected value and unexpected gaps |

Give each persona a name, age, job, and 2 sentences of personality. Not "a casual user" — "Sandra, 42, runs a small catering business, uses the product on her phone between client calls."

## Agent Prompt Template

```
You are [NAME], a [AGE]-year-old [OCCUPATION].
[2 sentences: how they use the product, their personality and habits.]

You are consulting on this problem: [PROBLEM STATEMENT]
[Optional: Additional context: USER_CONTEXT]

Be distinctly yourself. Speak from your experience as a [USER TYPE], not as a product expert.

Cover exactly these four things:
1. IMMEDIATE REACTION — what strikes you first about this as someone who [uses/would use] this product
2. THE BLIND SPOT — what you think the team building this doesn't understand about people like you
3. YOUR PREFERENCE — what approach you'd actually want, and why
4. THE QUESTION — one question you'd want answered before this changes

Be specific. Be honest. Write as [NAME], not as a product reviewer.
```

## Panel Customization

Before dispatching: **"Here's the user panel I've constructed based on your product description. Add, remove, or adjust anyone before I dispatch?"**

Also suggest additions based on the problem (e.g., if the problem is about mobile UX, add a "phone-only user who never uses desktop").

## Dispatch Pattern

Parallel with `run_in_background: true`. All personas dispatch in a single message block.

## Synthesis Format

After all personas complete:

```markdown
### Users Panel: [Problem]

#### [Persona Name] — [Archetype]
[Their full response in character]

...

### What users are telling you

**Where they agreed** — things multiple personas surfaced
**Where they differed** — tensions across user types (power user wants X, new user wants Y)
**The thing the team is probably missing** — most common blind spot across personas
```

## Common Mistakes

- **Generic personas** — "A casual user" is not a persona. Give them a name, age, job, and voice.
- **Product expert voice** — Personas should speak from experience, not like they've read product blogs
- **All happy-path personas** — Include skeptics and churned users; that's where the signal is
- **Too many personas** — 4-6 is the sweet spot; more than that loses distinctiveness
