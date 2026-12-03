---
name: egm-write-doc
description: Elephant-Goldfish Model phase 2. Turns the design discussion into a markdown design doc, written one section at a time (Problem, Technical Plan, Alternatives, Detailed Implementation) and saved in the repo as the source of truth for the feature. Use after egm-propose, or when asked to write the EGM design doc.
---

# EGM design doc

The design doc is the new source code. It holds every design judgment that would otherwise be buried in code nobody reads, and it is what fresh sessions use to get back up to speed.

## Where it goes

Use the repo's existing design-doc location if there is one. Otherwise use `docs/design/<feature-slug>.md`. Confirm the path with the user before writing.

## Write one section at a time

Never write the whole doc in one go. Write a section, show it, take corrections, then move on. Sections, in this order:

1. **The Problem.** A plain-English description of the business problem in 3–5 sentences. A casual reader should understand what this is trying to accomplish.
2. **The Technical Plan.** A jargon-light explanation of the major components and how they fit together, with a block diagram if it helps. Explanatory prose, not a spec.
3. **Alternatives.** Every significant approach that was considered and rejected during the design discussion, and why. These are guardrails against future hallucinations and re-arguing settled decisions, so don't skip any.
4. **Detailed Implementation.** The longest section. A step-by-step implementation plan that lists **every file to be created or changed**, with the rationale for each and what changes in it. Order the steps so each one builds on the last. Reference existing files by path so a fresh session can read them.

## Rules

- Only write what was actually decided in the session. If something is undecided, raise it with the user instead of filling the gap.
- Reference real files by repo-relative path. Check that every path you cite exists (or is marked as new).
- Save the file after each section so progress survives a crash.
- When all four sections are done, suggest the Goldfish checks: `egm-goldfish-comprehend`, then `egm-goldfish-critic`, then `egm-goldfish-ready`.
