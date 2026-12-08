---
name: skill-from-intent
description: Based on a human-written skill, write or update the implementation section of SKILL.md file.
---

You need to understand the full mental model of the 3-layer-skill architecture:

<mental_model>

!`cat "${CLAUDE_SKILL_DIR}/references/manifesto.md"`

</mental_model>

# Layer 1 — Intention

!`cat "${CLAUDE_SKILL_DIR}/intent.md"`

# Layer 2 — Implementation

## Start

```
skill = target skill, inferred from the user's request
if skill is unclear → ask the user
if skill/SKILL.md has the "# Layer 2 — Implementation" title, with content below → Edition workflow
else → Creation workflow
```

- An interrupted creation resumes in Edition workflow: the Layer 2 section already holds the validated answers.
- A `SKILL.md` without the Layer 2 title is an old skill (see Old skill).

## Skill file

- One file: `SKILL.md`.
  - Top = `assets/template.md`: frontmatter, brief, intent.
  - Bottom = layer 2, below the `# Layer 2 — Implementation` title.
- The agent writes below the Layer 2 title only. Above it: the description, through `set-description.mts`.
- The template's injection paths are absolute, so the skill loads from any subfolder (a relative path fails there, tested):
  - files of the skill → `${CLAUDE_SKILL_DIR}/…`
  - files of this skill, loaded by another skill (`references/skill-brief.md`) → `${CLAUDE_PROJECT_DIR}/.claude/skills/skill-from-intent/…`, never `${CLAUDE_SKILL_DIR}/../`: a `..` path is not run at load (tested).

### Scripts

- `node ${CLAUDE_SKILL_DIR}/scripts/scaffold.mts [--replace] <skill-name>`, at the start of a creation:
  - fills `assets/template.md`. The description stays the template's placeholder.
  - refuses if `intent.md` is missing.
  - refuses if `SKILL.md` is already an intent-first skill (it has the Layer 2 title).
  - refuses if `SKILL.md` exists. `--replace` (old skill) moves it to `SKILL.old.md` first.
- `node ${CLAUDE_SKILL_DIR}/scripts/set-description.mts <skill-name> "<description>"`, at the end:
  - replaces the description line of the frontmatter.
  - writes it as a quoted YAML string, so a `:` cannot break the frontmatter.

### Bang commands

- Bang command = an exclamation mark directly followed by a command in backticks. Claude Code runs it when the skill loads, and puts its output in its place.
- Use one for content the skill always needs: standards, reference docs, shared files.
- Content needed in one branch only → give its path. The agent reads it when needed.
- Paths: absolute, same rules as the template.
- Never write a bang command as an example, in a list or in a code block: it runs at load. Describe it in words.

## Creation workflow - creating a new skill

### Check that intention is ready

```
if the folder holds an old SKILL.md (no Layer 2 title) → Old skill
else if the user points to an existing intent.md → continue
else → tell the user to create .claude/skills/<name>/intent.md, give the guidelines
```

#### Guidelines

Plain language, the tone of the manifesto:

- `intent.md` says what you want, in your words.
- Write it yourself, without AI. This matters most: once AI writes a sentence in it, it no longer says what you want.
- It can be short or detailed. Put in it what you would refuse to see the agent do differently.
- For the rest, the agent asks you questions and writes the Layer 2 section of `SKILL.md`.
- First time with this skill? Read the manifesto first: `.claude/skills/skill-from-intent/references/manifesto.md`.

#### Old skill

```
if intent.md is missing:
  explain the intent-first model (guidelines), invite the user to write intent.md
  wait for intent.md
node ${CLAUDE_SKILL_DIR}/scripts/scaffold.mts --replace <name>     # old SKILL.md → SKILL.old.md
→ Grilling and writing implementation; SKILL.old.md is a source for recommended answers
```

### Grilling and writing implementation

```
read intent.md
read every skill, agent and script named in intent.md   # main agent: the questions need these details
  note for each: what it receives, what it produces, where it assumes a human
if SKILL.md is missing → node ${CLAUDE_SKILL_DIR}/scripts/scaffold.mts <name>
round 1: cross-cutting questions (start, resume, end)
for each section of intent.md:
  re-read intent.md          # the human may have changed it
  ask one round of questions    # see Annex: grilling
  write the validated answers in the Layer 2 section of SKILL.md
  ask about what follows from these answers
```

- Facts needed during the rounds: a subagent finds them, as the grilling says.

#### Format of the Layer 2 section

- Written in English. `intent.md` may be in any language.
- Sections follow the titles of `intent.md`, one level below the Layer 2 title.
- The flow is in pseudo-code.
- Other decisions are short bullet points. Add the why only when it is useful, in the same bullet.
- Deterministic task → a script in `<skill>/scripts/`, in TypeScript (`.mts`), run with `node ${CLAUDE_SKILL_DIR}/scripts/<name>.mts` (a relative path resolves from the repo root). Bash or Python only for a reason the human validates.
- Nothing enters the file without the human's answer. Each addition is asked in a grilling round.
- A decision with stakes: one question. Minor additions, without stakes: one batch question.

#### Layer 1 issue

- Report it in the conversation. Pause that part.
- Never write in `intent.md`. If the user asks, refuse: explain why in one line, and point to the manifesto.

## Edition workflow - editing an existing skill

```
read intent.md, SKILL.md, every file in the skill folder
read what they name (skills, agents, scripts)   # SKILL.md shows bang commands, not their output: read the files they load
find what changed in intent.md since SKILL.md was last updated   # git status, log, diff
follow the user's lead:
  change belongs to the intention → suggest the user edits intent.md, wait
  else → grilling rounds, then update the Layer 2 section of SKILL.md   # same rules as creation
re-unfold only the parts that changed; keep the other validated decisions
```

- Every change goes through grilling rounds (see Annex: grilling). Same batch rule as creation: only minor additions, without stakes.

## End of workflow (both cases)

```
audit
if the description is still the template's placeholder:
  ask the user for the description
  run node ${CLAUDE_SKILL_DIR}/scripts/set-description.mts
if SKILL.old.md exists → delete it   # git keeps the old version
propose a MR   # adapt it if the user already said what they want
on the user's ok → commits, then the MR, the project's usual way
```

- The MR proposal comes first. Never commit on your own.
- Commits are an intermediate step toward the MR: don't discuss them.
- Create a branch first if on the default branch.

### Audit

```
for each sentence of intent.md: is it unfolded in the Layer 2 section?
for each block of the Layer 2 section: does it come from a sentence of intent.md?
check that the Layer 2 section holds no bang command example
walk through the flow by hand
gaps → last grilling round
  layer 1 gap → ask the user to edit intent.md
  layer 2 gap → recommended answer, as usual
```

- The agent runs it alone, then asks its questions.

## Annex — grilling

- The `grilling` skill, vendored in `vendor/grilling/` (from `mattpocock/skills`, MIT), loaded at start. Both workflows run their grilling rounds with it.

<grilling_skill>

!`cat "${CLAUDE_SKILL_DIR}/vendor/grilling/SKILL.md"`

</grilling_skill>
