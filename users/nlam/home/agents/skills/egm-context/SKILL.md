---
name: egm-context
description: Elephant-Goldfish Model phase 1, step 1. Loads a codebase's design docs or READMEs into the session and plays back a high-level understanding for the user to correct before any design work starts. Use at the start of an EGM feature on an existing codebase, or when asked to load context or "feed the elephant".
---

# EGM context loading

If the model misunderstands the system in minute one, it writes bad code in minute ten. Correct its understanding first.

## Steps

1. Ask what to load if the user hasn't said: design docs (e.g. `docs/design/`), the README.md hierarchy from `egm-bootstrap`, or a specific source subtree. Prefer docs and READMEs over raw code: they are far smaller than the code and carry the intent.
2. Read them. Only open source files when a doc points at them or something is missing.
3. Give the user a high-level description of what you learned: the purpose of the system, the major subsystems and how they connect, key design patterns and conventions, and anything that looked inconsistent or unclear.
4. Ask the user to correct anything wrong. When they point you at a file, read it and restate the corrected understanding.
5. Do not write code or propose features. When the user is satisfied, suggest `egm-interview` as the next step.

Skip this skill for a brand-new project with no existing context.
