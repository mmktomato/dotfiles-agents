---
name: building-plans-autonomously
description: "Builds a plan and refines it through repeated independent reviews without asking the user. Use when asked to build a plan autonomously."
---

# Building Plans Autonomously

The goal is to improve your own output without the user in the loop.
You draft a plan, get it reviewed by another model, revise it, and repeat.

## User input

- Goal
    - What the plan should achieve.
- Additional instructions (optional)
    - If given, follow them throughout the whole loop.

## Before starting

If the model you are running on is the same as the review model (`fable`), warn the user first.
A review by the same model tends to share your blind spots.
Then ask the user whether to continue. If they decline, stop.

## Workflow

Repeat the following round until a termination condition is met.

1. Build or revise the plan with the `/building-plans` skill.
    - In round 1, you may ask the user questions, including the plan confirmation.
    - From round 2 on, don't ask the user anything. Decide on your own.
    - From round 2 on, address the findings of the previous review.
      For each finding, either fix the plan or note why you rejected it.
2. Write a review request with the `/requesting-review` skill.
    - Don't show its delegation prompt to the user. You use it in the next step.
    - Make the prompt tell the reviewer to rate each finding as critical, major or minor.
3. Run the review with `claude --model fable -p "<delegation prompt>"`.
    - Pass the prompt as a single argument. Don't use pipes or redirects.
    - The review may take long. Use a long timeout.
    - If the result file is missing, use the command's stdout as the result.
4. Check the termination conditions.

## Termination conditions

Stop when either of these is true.

- The plan is refined enough.
    - The latest review has no critical or major findings.
    - Or every remaining finding is one you have rejected with a clear reason.
- You have run 5 rounds of planning and review.

## Recording decisions

Keep a log of every decision you made on your own.
This includes answers you would have asked the user for, and review findings you rejected.
Record each one with the round number and the reason.

## Final report

When the loop ends, tell the user:

- The number of rounds run and which termination condition was met
- Every decision you made on your own, with its reason
- Any review findings left unresolved
