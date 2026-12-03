---
name: egm-goldfish-ready
description: Elephant-Goldfish Model phase 3. Has a fresh subagent act as an engineer on the codebase and say whether a design doc has everything needed to implement the feature in one pass, then answers its questions in the doc. Use after egm-goldfish-critic, or when asked if a design doc is ready to implement.
---

# EGM Goldfish: implementation readiness

## Steps

1. Find the design doc. Ask for the path if it isn't obvious.
2. Spawn a **fresh subagent** (general-purpose) with no context from this session. Give it only this prompt, with the path filled in:

   > You are a software engineer experienced with this codebase. Read the design doc at `<path>` and the files it references. Does it have absolutely all the information you would need to implement this feature successfully on your first pass? List every question you would need answered and every ambiguity that would make you guess. Do not write any code.

3. Bring each question to the user. Answer it **in the doc**, not just in chat, so the next fresh session has the answer.
4. Repeat with a new fresh subagent until there are no important missing items or unresolved ambiguities.
5. Recommend that a human reviews and approves the doc before implementation. If the user is working solo, say so and let them decide.
6. Then suggest `egm-implement`.
