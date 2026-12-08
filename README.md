# skill-from-intent

Write a Claude Code skill from your intent.

- You write `intent.md`: what you want, in your words, without AI.
- `/skill-from-intent` grills you, then writes the implementation in `SKILL.md`.
- The intent always wins. The implementation details it, never contradicts it.

The model behind it: [manifesto](.claude/skills/skill-from-intent/references/manifesto.md) (in French).

## Files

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
│   ├── scaffold.mts         creates SKILL.md from the template
│   └── set-description.mts  writes the description in the frontmatter
└── vendor/grilling/    the grilling skill, from mattpocock/skills@fe3b143 (MIT)
```

## Third party

`vendor/grilling/` keeps its own MIT license (Matt Pocock).
