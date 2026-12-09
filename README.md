# skill-from-intent

Write a Claude Code skill from your intent.

![You write intent.md. /skill-from-intent grills you, then writes the implementation in SKILL.md. The agent runs it.](docs/flow.svg)

## Why

- A vibe-coded skill loses the intent. It stays in the first prompt; git only keeps text written by AI.
- A hand-written skill cannot carry every detail. It grows huge.
- A vague prompt ("fix the bug") cannot be improved. It is a black box.
- As soon as AI writes one sentence in a human text, it stops being readable by a human.

So a skill has three layers:

| Layer | Nature | Author | Committed |
| ----- | ------ | ------ | --------- |
| 1. Intention | The folded flow: what the human wants, in a few words | Human only | Yes |
| 2. Implementation | The same flow, unfolded: every case, every branch, every detail | AI, validated by the human | Yes |
| 3. Interpretation | What the agent does during a run | AI | No |

Layer 2 adds no intent: it is layer 1, unfolded.

**[Read the manifesto →](.claude/skills/skill-from-intent/references/manifesto.md)** who writes what, the cursor, the cycle, the audit (in French).

## Quick start

1. Copy `.claude/skills/skill-from-intent/` into your project's `.claude/skills/`. Requires bash.
2. Write `.claude/skills/<name>/intent.md`: what you want, in your words, without AI.
3. Run `/skill-from-intent <name>`: it grills you, then writes the implementation in `SKILL.md`.
4. To change the skill: edit `intent.md`, run `/skill-from-intent <name>` again.

## Built with itself

This skill is its own example: read its [intent.md](.claude/skills/skill-from-intent/intent.md) (layer 1, written by hand), then its [SKILL.md](.claude/skills/skill-from-intent/SKILL.md) (layer 2).

<details>
<summary>Files</summary>

```
.claude/skills/skill-from-intent/
├── SKILL.md            the skill: loads the manifesto and the intent, then its implementation
├── intent.md           the human's intent for this skill
├── references/
│   ├── manifesto.md    the model: intent, implementation, interpretation
│   └── skill-brief.md  how an intent-first skill reads its two layers
├── assets/
│   └── template.md     top of every SKILL.md the skill creates
├── scripts/
│   ├── scaffold.sh          creates SKILL.md from the template
│   └── set-description.sh   writes the description in the frontmatter
└── vendor/grilling/    the grilling skill, from mattpocock/skills@fe3b143 (MIT)
docs/
└── flow.excalidraw     source of the diagram above (open it on excalidraw.com)
```

</details>

## Third party

`vendor/grilling/` keeps its own MIT license (Matt Pocock).
