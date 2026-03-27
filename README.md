# idea-counsel

A set of Claude Code skills for thinking through problems using parallel expert panels before committing to an approach.

## What it does

Dispatches 7 panels simultaneously — users, visionaries, product craft, contrarians, outsiders, investors, and engineers — each responding in character from their distinct lens. Results are synthesized into convergence/divergence analysis and a ranked set of approaches.

Use `/idea-counsel` to run all panels at once, or use individual variants for a specific lens:

| Skill | When to use |
|-------|-------------|
| `/idea-counsel` | Full session — all 7 panels in parallel |
| `/idea-counsel-users` | User perspective only |
| `/idea-counsel-product-craft` | Product philosophy — Chesky, Moesta, Fadell, Zhuo |
| `/idea-counsel-visionaries` | Think bigger — Musk, Bezos, Jobs + domain wildcard |
| `/idea-counsel-contrarians` | Stress-test assumptions |
| `/idea-counsel-outsiders` | Analogies from outside your field |
| `/idea-counsel-investors` | Market/defensibility lens |
| `/idea-counsel-engineers` | Feasibility constraints before committing to a direction |

## Install

```bash
git clone https://github.com/YOUR_USERNAME/idea-counsel-skills
cd idea-counsel-skills && bash install.sh
```

## Usage

In Claude Code:

```
/idea-counsel our checkout flow is too slow and users are dropping off
```

The skill asks ≤2 sharpening questions, presents the panels for customization, then dispatches all 7 in parallel and synthesizes results as they arrive.
