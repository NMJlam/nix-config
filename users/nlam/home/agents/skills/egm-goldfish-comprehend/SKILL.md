---
name: egm-goldfish-comprehend
description: Elephant-Goldfish Model phase 3. Tests whether a design doc stands on its own by having a fresh subagent with no context explain the feature and the current system from only the doc and the files it references. Use after egm-write-doc, or when asked for a goldfish or comprehension test of a design doc.
---

# EGM Goldfish: comprehension test

A design doc can look complete only because the current session already knows everything. A Goldfish has no memory: it only knows what's in front of it.

## Steps

1. Find the design doc. Ask for the path if it isn't obvious.
2. Spawn a **fresh subagent** (general-purpose) so it has none of this session's context. Give it only this prompt, with the path filled in:

   > Read the design doc at `<path>` and the files it references. Do not read anything else. Tell me what the doc is trying to accomplish, and how the system currently works as it relates to this feature. Then list anything you had to guess at or couldn't work out from the doc and those files.

   Do not add background, summaries, or hints from this session.
3. Compare its explanation with what was actually agreed. List every misunderstanding, gap, or guess.
4. For each one, propose the specific addition to the doc that would have prevented it. Apply them once the user agrees.
5. Repeat with a new fresh subagent until its explanation matches. Do not skip this loop.
6. When it passes, suggest `egm-goldfish-critic`.
