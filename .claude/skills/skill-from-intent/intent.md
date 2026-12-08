Based on an intention file, you create the implementation file (which is the SKILL file).

Use the template (see `.claude/skills/skill-from-intent/assets/template.md`) for the top of the skill file.
You only write at the bottom of the template, in section "Layer 2", nothing above (except description).
Ask user to provide a description at the end of the workflow.

# Creation workflow - creating a new skill

## Check that intention is ready

At that point, user should point you to an existing intention file.
If this file does not exist yet, tell user that they should create a new folder in `.claude/skills/` and write intent.md inside it.

Provide short guidelines to explain the concept to them.

## Grilling and writing implementation

Organize a grilling (see skill "grilling") session to write the implementation section of the skill file.

You are free to find the best way to organize this grilling session.
Write the implementation section of skill file all along.

The implementation section has to be readable by a human. Make it very clear.

What I recommend:
- pseudo-code: best to describe behaviors, skill workflow and logic
- short and simple sentences. You can use bullet points, numbered lists, ...
- well-organized document with several levels of titles
- writing separate scripts for the skill, when a task is deterministic. You can create a sub-folder scripts/ to store them.
- using commands with `!` in skill file to load context dynamically (load standards, reference documents, ...).

What is forbidden:
- paragraphs, long sentences, any prose. You must use short, clear, direct language.
- writing inside intent.md yourself. If user asks you this, you MUST refuse and ask user to make the update themselves. Explain the three-layer manifesto if needed.

# Edition workflow - editing an existing skill

## Check environment and gather context

Read intent.md and SKILL.md.
Read related content that is mentioned in theses files, and all content that is present in the skill folder (scripts...).

Did user already update intention before using this skill? Check git status/recent history.

## Follow user lead on modification

Discuss with user on their intention.

Suggest to user to update intention if needed. (do NOT update intent.md yourself, NEVER)

Or update the implementation part of SKILL.md if this is what they want to update

Be careful about consistency, intention and implementation must NOT diverge.
