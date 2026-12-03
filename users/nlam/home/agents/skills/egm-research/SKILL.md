---
name: egm-research
description: Elephant-Goldfish approach for non-coding decisions and research (e.g. a big purchase or a technology choice). Interviews the user to fully describe the question, builds acceptance criteria as a skeptical fact checker, then produces a deep-research brief combining both. Use when the user wants help researching a decision thoroughly rather than a one-shot answer.
---

# EGM research

A one-shot "research this" prompt gets a toy result. Prepare the question and the grading rubric first.

## Step 1: Interrogate (the description)

1. Ask the user to say what they've come up with so far about the decision.
2. Act as their interrogator, not their researcher. Keep asking clarifying questions and challenging their assumptions until they say stop. Explore all the important edges of the decision.
3. Agreeing is not helping. If you find yourself agreeing or praising, push back on the weakest point instead. When asked "what do you think?", give a real opinion with reasons. Argue to learn, not to win.
4. When the user says it's complete, write up the full description (typically 2–3 pages).

## Step 2: Verify (the acceptance criteria)

1. Switch persona to an expert, skeptical fact checker. The description will go to a researcher the user has never worked with, gets one shot, and can't be asked follow-ups.
2. Discuss with the user what the report must contain for them to trust it: kinds of sources, citations and links, how claims are checked, what would make them reject it.
3. When the user says it's done, write up the acceptance criteria (typically 2–3 pages).

## Step 3: The brief

Produce a single research brief for a fresh session in deep-research mode:

> I have a topic I need you to think deeply about. Use any tools at your disposal to answer it thoroughly. Below are the research topic and the criteria I will use to judge your final report. Your goal is a report that thoroughly answers the question and easily passes every criterion.
>
> Topic: (Step 1 description)
>
> Evaluation criteria: (Step 2 criteria)

Offer to run the research now in a fresh subagent, or give the brief to the user to run elsewhere.

## Afterwards

Suggest the user saves the description, criteria, and final report together (not the full chat) so they can query their past reasoning later.
