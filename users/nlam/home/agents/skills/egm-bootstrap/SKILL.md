---
name: egm-bootstrap
description: Elephant-Goldfish Model setup for an existing codebase. Builds a hierarchy of README.md files from the leaf directories up to the root so a fresh session can understand the repo from the READMEs instead of the code. Use when asked to bootstrap EGM, "feed the elephant", or document a large undocumented codebase for AI context.
---

# EGM bootstrap ("peanuts and hay")

Feeding a model the whole source tree makes it choke. Instead, build small, compressed bites of context: one README.md per directory, generated bottom-up, each one checked by a human.

## Steps

1. **Scope.** Ask which subtree to cover (default: the repo root) and which directories to skip (vendored code, generated code, build output). List the directory tree and confirm the plan with the user.
2. **Leaves first.** For each leaf directory (no subdirectories with code), read the files in it and write `README.md` that:
   - (a) explains the purpose of the directory and the files in it, and
   - (b) lists every file in the directory with a short description of what it does.
3. **Human check.** Leaf READMEs are often about half wrong, because only the code is available to go on. After each batch of leaves, stop and ask the user to review and fix them (5–10 minutes per directory). Do not roll up past a directory until its children are approved.
4. **Roll up one level at a time.** For each parent directory, read the README.md files in all its subdirectories, then read only the code in that directory itself, and write its `README.md` with the same (a)/(b) structure. Use the child READMEs for subdirectories; do not re-read their code.
5. **Repeat** level by level until the root has a README.md.

## Notes

- Never overwrite an existing README.md without asking; offer to merge instead.
- The READMEs are scaffolding. Once design docs (see `egm-write-doc`) reference every code file, the READMEs can be deleted.
- After bootstrapping, the next step is `egm-context` for a new feature.
