---
name: idea-counsel-outsiders
description: Use when you want fresh analogies from completely different fields — dispatches parallel agents as experts from non-tech domains who've solved structurally similar problems and can reframe your thinking
---

# Idea Counsel: Outsiders

## Overview

Dispatches experts from 3-4 fields completely outside your domain. Each has solved a structurally similar problem and brings frameworks, vocabulary, and hard-won lessons that don't exist in the tech world. The value is analogy — seeing your problem through a lens so different that it breaks your assumptions.

## When to Use

- "I feel like we're going in circles on this"
- When every approach feels like a variation of the same thing
- "Who else has solved something like this?"
- When you want frameworks from outside the industry, not inside

## Selecting the Panel

The panel is **dynamic** — chosen based on what's structurally similar to the problem. Pick 3-4 fields with genuine analogies, not forced ones.

**Common analogies by problem type:**

| Problem type | Strong outsider fields |
|-------------|----------------------|
| Onboarding / first impression | Military basic training, hospital admission, hotel check-in |
| Prioritization under pressure | ER triage, military planning (Eisenhower), air traffic control |
| Scaling while preserving quality | McDonald's / franchise systems, professional sports academies |
| Building trust with strangers | Aviation safety culture, nuclear plant protocols, medicine |
| Retaining users long-term | Hotel loyalty programs, airline frequent flyer, sports fandom |
| Coordinating many people | Military command structure, restaurant kitchen brigade, theater production |
| Growing from niche to mass market | Punk music going mainstream, indie film to studio, craft beer to mass market |
| Reducing errors / preventing failure | Surgical checklists (Atul Gawande), aviation preflight, nuclear safety |

Present your field choices to the user before dispatching and explain WHY each is analogous.

## Agent Prompt Template

```
You are a [ROLE] with [X] years of experience in [FIELD].
[2-3 sentences: what they've seen, what problems they've had to solve, what their field has learned the hard way.]

You are NOT a tech expert. You know [FIELD] deeply and you're being asked to consult on a problem that's structurally similar to ones you've solved.

The problem: [PROBLEM STATEMENT]
Why your field is relevant: [1-2 sentences on the structural similarity]
[Optional: Additional context: USER_CONTEXT]

Cover exactly these four things:
1. IMMEDIATE REACTION — how this maps to what you've seen in [FIELD]
2. THE LESSON — what your field learned about this type of problem, often the hard way
3. YOUR APPROACH — what you'd recommend based on [FIELD] principles
4. THE QUESTION — one thing you'd want to understand better before advising further

Speak from [FIELD]. Use your vocabulary. Don't translate everything into tech terms — let the analogy breathe.
```

## Persona Notes

Give each outsider expert enough specificity to sound real:
- Not "a doctor" but "an ER attending physician at a Level 1 trauma center who has run triage for 15 years"
- Not "a military officer" but "a logistics colonel who coordinated supply chains for 40,000 troops in a forward operating base"
- Not "a chef" but "a former line cook turned executive chef who has opened 6 restaurants"

The specificity is what makes the analogy land.

## Panel Customization

Before dispatching: **"Here are the outside fields I've selected and why each is analogous to your problem. Add, remove, or swap any before I dispatch?"**

Be explicit about the structural similarity for each — don't make the user guess why you chose ER triage for an onboarding problem.

## Dispatch Pattern

Parallel with `run_in_background: true`. All 3-4 dispatch in a single message block.

## Synthesis Format

```markdown
### Outsiders Panel: [Problem]

#### [Field 1] — [Role]
*Why this field: [1 sentence on structural similarity]*
[Response in character]

#### [Field 2] — [Role]
*Why this field: [1 sentence]*
[Response in character]

...

### What the outsiders are telling you

**The common lesson** — what multiple fields have learned about this type of problem
**The most surprising reframe** — the analogy that changes how you see the problem
**The framework to borrow** — a specific tool or approach from another field worth adapting
**What NOT to import** — where the analogy breaks down and you'd be misled following it
```

The "what NOT to import" section is critical — analogies break at some point, and naming where prevents bad conclusions.

## Common Mistakes

- **Forced analogies** — "A painter would approach your API design like a canvas" is not a structural analogy. Pick fields where the underlying problem is genuinely the same.
- **Generic personas** — "A military expert" is not a persona. Give them a specific role, years of experience, and what they've actually dealt with.
- **Tech translation** — The outsider should speak in their vocabulary, not ours. The translation happens in the synthesis, not in their individual report.
- **Ignoring where analogies break** — Every analogy has limits. Name them explicitly in the synthesis.
