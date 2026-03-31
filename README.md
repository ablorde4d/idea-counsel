# idea-counsel

Think through hard problems before committing to an approach. Dispatches 7 expert panels in parallel — each responding in character from a distinct lens — then synthesizes convergence, divergence, and a ranked set of approaches.

Counsel and council both appropriate!

---

## How it works

You describe a problem. The skill asks ≤2 sharpening questions, presents the panels for customization, then fires all 7 simultaneously. As each panel returns, the most striking insight is surfaced immediately — you don't wait for all 7. Once complete, a synthesis names where panels agreed, where they diverged, and which approaches are worth pursuing.

**The key signal is cross-panel convergence.** When a visionary and a contrarian point the same direction, that's strong. When they split, the tension is named explicitly.

---

## Panels

| Panel | Members | When to use alone |
|-------|---------|-------------------|
| **Users** | Constructed per problem — investment pros, operators, skeptics, churned users | "What do our users actually need?" |
| **Visionaries** | Elon Musk, Jeff Bezos, Steve Jobs + domain wildcard | "Are we thinking big enough?" |
| **Product Craft** | Brian Chesky, Bob Moesta, Tony Fadell, Julie Zhuo + domain practitioner | "Is this the right product decision?" |
| **Contrarians** | Assumption Auditor, Pessimist, Simplifier, Devil's Advocate | "What are we getting wrong?" |
| **Outsiders** | 3–4 experts from non-tech fields with structural analogies to the problem | "Who else has solved something like this?" |
| **Investors** | Marc Andreessen, Peter Thiel + 2 dynamic domain slots | "Is this a real bet worth making?" |
| **Engineers** | Systems Realist, Senior Engineer, Platform/Infra + domain specialist | "What are the constraints before we commit?" |

Several panels have **dynamic slots** that are chosen based on your specific problem:
- **Visionaries**: domain wildcard (Satya Nadella for B2B/enterprise, Jensen Huang for deep tech, etc.)
- **Product Craft**: 5th seat is a practitioner who has built in the relevant domain
- **Investors**: slots 3 & 4 match your market (Jason Lemkin + David Sacks for B2B SaaS, Paul Graham + Bill Gurley for marketplace, etc.)
- **Engineers**: domain specialist matches the technical area (ML engineer, database engineer, security engineer, etc.)

---

## Install

**SSH:**
```bash
git clone git@github.com:ablorde4d/idea-counsel.git
cd idea-counsel && bash install.sh
```

**HTTPS:**
```bash
git clone https://github.com/ablorde4d/idea-counsel.git
cd idea-counsel && bash install.sh
```

The install script copies all skill directories into `~/.claude/skills/`. To install to a custom location:

```bash
CLAUDE_SKILLS_DIR=/path/to/skills bash install.sh
```

---

## Usage

**Full session — all 7 panels:**
```
/idea-counsel our deal list is too slow when sorted by last interaction
```

**Single panel:**
```
/idea-counsel-engineers we want to add real-time sync to the mobile app
/idea-counsel-contrarians we're planning to launch a freemium tier
/idea-counsel-outsiders our onboarding completion rate is 40%
```

The combined `/idea-counsel` skill:
1. Asks ≤2 sharpening questions (users + main constraint)
2. Presents all 7 panels with dynamic slot selections — you can swap anyone
3. Dispatches all 7 simultaneously with `run_in_background: true`
4. Surfaces each panel's headline insight as it arrives
5. Compiles a full synthesis with convergence table and starting point recommendation

---

## Output format

Each panel returns individual voices in character, then the synthesis compiles:

- **Where they converged** — approaches backed by multiple panels
- **Where they diverged** — named tensions worth exploring
- **Top approaches table** — ranked by panel backing and trade-offs
- **Starting point** — which approach to try first and why

---

## Customizing panels

Before dispatch, you're shown the full panel list and asked: *"Add, remove, or adjust anyone?"* Common customizations:

- Swap a visionary for someone more relevant to your domain
- Add a 5th domain practitioner to Product Craft
- Replace investor slots with people more relevant to your market
- Add a network scientists panel for problems involving relationship graphs or information flow

---

## Philosophy

This skill was built on the observation that the most useful signal comes from **cross-disciplinary convergence**. A recommendation from product craft alone is easy to rationalize around. The same recommendation from product craft, contrarians, and outsiders pointing the same direction — that's harder to ignore.

The engineers panel is positioned as a **feasibility check, not a design review**. It runs in parallel with the others and assesses constraints on the problem, not on a specific direction. In the synthesis, engineer-flagged constraints are explicitly reconciled against approaches the other panels proposed.

---

## Credits

This skill was inspired by the review-squad plugin by the great team at 2389 Research!

https://skills.2389.ai/plugins/review-squad/
