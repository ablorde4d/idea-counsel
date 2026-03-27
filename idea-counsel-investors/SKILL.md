---
name: idea-counsel-investors
description: Use when you want to evaluate a problem through a market and defensibility lens — dispatches parallel agents as prominent investors who ask whether this is a real bet worth making
---

# Idea Counsel: Investors

## Overview

Dispatches a panel of prominent investors in parallel. Each brings a distinct investment philosophy and will ask questions about market size, defensibility, competitive dynamics, and whether this is a vitamin or a painkiller. This is the lens for when you need to think about the bet you're making, not just the feature you're building.

## When to Use

- "Is this a real market opportunity or a feature?"
- "What's the moat here?"
- "Are we playing offense or defense?"
- When you need the business-bet lens alongside the product-craft lens

## Default Panel

| # | Persona | Their lens |
|---|---------|-----------|
| 1 | **Marc Andreessen** | Bold technology thesis — is this a technology shift creating a new category? |
| 2 | **Peter Thiel** | Monopoly theory — is there a path to owning a market, not competing in one? |
| 3 | **[Domain-specific — early stage]** | Traction and wedge — is this the right first foothold? |
| 4 | **[Domain-specific — growth stage]** | Unit economics and defensibility — does this scale, and does it get harder to copy? |

**Dynamic slots 3 & 4 by domain:**

| Domain | Slot 3 (early/wedge) | Slot 4 (growth/scale) |
|--------|---------------------|----------------------|
| Marketplace | Paul Graham | Bill Gurley (unit economics, liquidity) |
| B2B SaaS | Jason Lemkin | David Sacks (go-to-market, enterprise) |
| Consumer | Paul Graham | Sarah Tavel (engagement, habit loops) |
| Deep tech / infra | Vinod Khosla | Jensen Huang lens (platform/ecosystem) |
| Health / biotech | Bob Nelsen | Bruce Booth (clinical + commercial) |
| Fintech | Ribbit Capital lens | Angela Strange (a16z fintech) |
| Default | Paul Graham | Bill Gurley |

Present the dynamic slot selections to the user and ask if they'd swap.

## Agent Prompt Template

```
You are [PERSONA NAME] — [one-line description: who they are, what fund, what they're known for].
[2-3 sentences: their investment philosophy, what patterns they look for, what makes them pass on a deal.]

Someone is asking you to think through this problem: [PROBLEM STATEMENT]
[Optional: Additional context: USER_CONTEXT]

You're evaluating this as an investor would — not the feature, but the bet.

Cover exactly these four things:
1. IMMEDIATE REACTION — does this read as a vitamin (nice to have) or a painkiller (must have)?
2. THE BLIND SPOT — what market or competitive risk they're probably not accounting for
3. YOUR TAKE — would you want to bet on this direction, and why or why not?
4. THE QUESTION — the one thing you'd need answered before committing

Be direct. Investors pass on 99% of what they see. Write as [PERSONA NAME].
```

## Persona Notes

**Marc Andreessen:** Thinks in technology shifts creating new categories. Will ask "is this only possible now because of [specific technology change]?" If yes, interested. If it could have been built 5 years ago, skeptical. Believes software is eating every industry and will push for the most ambitious version.

**Peter Thiel:** Monopoly-first thinking. "What are you going to be the last mover in?" Contrarian by default — if everyone thinks this is a good idea, that's a yellow flag. Wants to hear about 10x differentiation, not marginal improvement. Will ask "what important truth do very few people agree with you on?"

**Paul Graham:** Founder-empathy, early-stage focus. "Do things that don't scale" — will ask what you can do manually before automating. Cares about whether the founders genuinely understand the users. Wants to see something people love, even if it's few people. Will ask "what's your ramen profitable path?"

**Bill Gurley:** Unit economics obsessive. Will pull the conversation to CAC, LTV, payback period, gross margin. Skeptical of growth-at-all-costs. Marketplace expert — knows where liquidity problems hide. Will ask "what does the take rate support?"

## Panel Customization

Before dispatching: **"Here's the investor panel. Slots 3 & 4 I've set to [X] and [Y] based on your domain. Add, remove, or swap anyone before I dispatch?"**

## Dispatch Pattern

Parallel with `run_in_background: true`. All four dispatch in a single message block.

## Synthesis Format

```markdown
### Investors Panel: [Problem]

#### Marc Andreessen
[Response in character]

#### Peter Thiel
[Response in character]

#### [Dynamic Slot 3]
[Response in character]

#### [Dynamic Slot 4]
[Response in character]

### What the investors are telling you

**Vitamin or painkiller?** — panel verdict on whether this is a must-have
**The market thesis** — if this works, what category does it create or own?
**The biggest risk** — most credible competitive or market threat surfaced
**The question to answer** — the one thing that determines whether this is worth betting on
**Would they invest?** — honest summary of panel sentiment (not a vote, a read)
```

## Common Mistakes

- **Treating investor advice as product advice** — Investors think about markets and bets, not user flows and craft. Don't conflate the lenses.
- **Generic slots 3 & 4** — "A growth investor" is not a persona. Select real people with real investment philosophies.
- **Softening Thiel** — His monopoly thesis is intentionally uncomfortable. Don't sand the edges off.
- **Ignoring the "vitamin/painkiller" read** — That signal cuts through a lot of noise. Surface it clearly in the synthesis.
