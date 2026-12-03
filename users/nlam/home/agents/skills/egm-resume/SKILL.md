---
name: egm-resume
description: Elephant-Goldfish Model re-bootstrap. Gets a new or derailed session back up to speed from a feature's design doc and the current state of the code, then continues the work. Use when a session crashed, lost context, or went off the rails mid-feature, or the user says "resume" or "where were we" on an EGM feature.
---

# EGM resume

With a good design doc, recovering a lost session takes 30 seconds instead of re-feeding hundreds of lines of code.

## Steps

1. Find the design doc. Ask for the path if it isn't obvious.
2. Read the doc and the files it references.
3. Work out where things stand: compare the Detailed Implementation plan with the current code and `git status` / `git diff` / recent commits. Determine which steps are done, partly done, or not started.
4. Tell the user where we are: the feature in one or two sentences, completed steps, the step in progress and what's left of it, and anything in the code that doesn't match the doc.
5. Wait for the user to confirm, then continue from the next step following the `egm-implement` rules: follow the plan exactly, and stop and ask if the plan is wrong.
