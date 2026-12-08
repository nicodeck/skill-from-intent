# An intent-first skill

This skill is built with skill-from-intent, in three layers. You receive two of them: the human's intention, then its implementation. This brief tells you how to read them.

## The three layers

| Layer | Nature | Author | Committed |
| ----- | ------ | ------ | --------- |
| 1. Intention | The folded flow: what the human wants, in a few words | Human only | Yes |
| 2. Implementation | The same flow, unfolded: every case, every branch, every detail | AI, validated by the human | Yes |
| 3. Interpretation | What the agent does during a run | AI | No |

## Principles

1. **Layer 1 is the folded flow. Layer 2 is the same flow, unfolded.** Both express the same intention.
2. **Layer 1 always wins.** Layer 2 refines it. It never contradicts it.
3. **Layer 3 is disposable.** Below layer 2, everything belongs to the run.

## During the run

1. Layer 2 handles the expected cases. Follow it.
2. Layer 1 settles the unexpected cases.
3. If the two contradict each other, layer 1 wins. Apply it, and report the gap at the end of the run.
4. You never modify `intent.md` or `SKILL.md`. You report any critical gap if this is relevant. Changes go through `/skill-from-intent`.
