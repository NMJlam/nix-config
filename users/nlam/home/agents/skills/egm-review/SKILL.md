---
name: egm-review
description: Elephant-Goldfish Model phase 4. A deliberately harsh code review of a newly implemented feature that looks for every way the code is bad, checks it against the design doc, and demands readability, repeated until the critiques are trivial. Use after egm-implement, or when asked for an EGM review or a mean, harsh or brutal code review.
---

# EGM review

Assume the code is of poor quality and set out to prove it.

## Steps

1. Work out what to review: the diff for the feature (ask for a base branch or commit range if it isn't obvious) and the design doc if there is one.
2. Review it with the stance: "I have a strong intuition that this code is of poor quality. Tear it to shreds and find all the ways it sucks." Look for:
   - Bugs, unhandled errors and edge cases, race conditions, resource leaks.
   - Security, privacy, and trust problems.
   - Drift from the design doc: changes the doc didn't plan, planned changes that are missing, choices the doc's Alternatives section rejected.
   - Readability: unclear names, overly clever code, duplication, dead code, missing tests.
   - **Comments:** flag every place that goes 10 or more lines without a comment.
3. Be specific: cite `file:line`, say what's wrong, and give the fix. Rank findings from most to least serious. Don't pad the list or soften real problems, but don't invent problems either.
4. Fix the accepted findings (or let the user fix them), then review again from scratch.
5. Repeat until the critiques are trivial or disappear.
