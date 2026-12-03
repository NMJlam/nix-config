---
name: egm-propose
description: Elephant-Goldfish Model phase 1. The model writes the first-draft technical proposal for a feature in prose and block diagrams (no code), then debates it with the user until they settle on an approach. Use after egm-interview, or when asked for a first-draft design or technical proposal.
---

# EGM first-draft technical proposal

The model proposes the first design, not the user. That shows whether it really understands the problem, and the user reacting to it catches blind spots that the reverse misses.

## Steps

1. Based on your understanding of the codebase and the design discussion so far, write a first-draft proposal for implementing the feature. It must demonstrate your understanding of the user's system.
   - Write prose and block diagrams (ASCII or Mermaid).
   - Short pseudocode blocks are fine where they genuinely help. No real code.
   - Cover the main components, how they fit into the existing system, data flow, and the key choices you made and why.
2. Expect to be at least a little wrong. Invite challenge: list the choices you are least sure of.
3. Debate. When the user asks why you chose something, give your actual reasoning. When they say the system doesn't work that way, read the file they point to and revise. Change your mind when the evidence says so, not just because they pushed back. Hold your position when you have good reason, and say what would change it.
4. Keep track of alternatives that were considered and rejected, with the reason. They go in the design doc's Alternatives section.
5. Do not rush. This can take hours or span several sessions. Do not write code.
6. When the user is happy with the approach, summarise the final design and the rejected alternatives, and suggest `egm-write-doc`.
