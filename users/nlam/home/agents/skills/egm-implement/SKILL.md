---
name: egm-implement
description: Elephant-Goldfish Model phase 4. Implements a feature by following its finished design doc exactly, file by file, with no unplanned changes. Use when an EGM design doc has passed the Goldfish checks and the user asks to implement it.
---

# EGM implementation

Now, and only now, write code. The design doc is the plan; follow it.

## Steps

1. Find the design doc. Ask for the path if it isn't obvious.
2. Read the doc and every file it references before changing anything.
3. Implement the feature as described, following the Detailed Implementation section step by step and in order.
4. **Follow the plan exactly.**
   - Only create or change the files the doc lists.
   - Don't add features, refactors, abstractions, or dependencies the doc doesn't call for.
   - Don't invent APIs. If an API or file the doc relies on doesn't exist or doesn't behave as described, stop and tell the user.
5. If the plan turns out to be wrong or incomplete, **stop and ask** rather than improvising. Fix the doc first, then continue, so the doc stays the source of truth.
6. Comment the code so it is readable on its own: avoid long stretches without a comment, and explain why, not what.
7. After each step, run the relevant build and tests where they exist.
8. When done, report which plan steps were completed and anything that deviated (there should be nothing unapproved). Suggest `egm-review`.

If the session crashes or drifts, a new session can pick up with `egm-resume`.
