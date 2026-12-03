---
name: egm-goldfish-critic
description: Elephant-Goldfish Model phase 3. Has a fresh subagent act as an expert technical reviewer of a design doc to find missed edge cases, faulty assumptions and ambiguities, then folds the worthwhile findings into the doc. Use after egm-goldfish-comprehend, or when asked for a critic or goldfish review of a design doc.
---

# EGM Goldfish: critic review

## Steps

1. Find the design doc. Ask for the path if it isn't obvious.
2. Spawn a **fresh subagent** (general-purpose) with no context from this session. Give it only this prompt, with the path filled in:

   > Assume the role of an expert technical reviewer. Read the design doc at `<path>` and all the files it references. Tell me all the things I missed, all the faulty assumptions, all the edge cases I'm missing, and the things I should have considered but did not. Every mistake and ambiguity you find makes you more helpful and useful. Rank your findings from most to least serious.

3. Triage the findings with the user. Expect only around a third to be genuinely valuable. For each, say whether you think it's real, already covered, or a nitpick, and why. The user decides.
4. Update the doc with the accepted findings. If a finding changes the design, record the rejected path in Alternatives.
5. Repeat with a new fresh subagent until the findings are consistently nitpicks.
6. Then suggest `egm-goldfish-ready`.
