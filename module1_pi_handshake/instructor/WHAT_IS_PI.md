# What Is Pi (Module 1 Concept Note)

## Purpose of this note
Use this note in the first 7 to 10 minutes of Module 1 before the live demo.

## What Pi is
Pi is an agent harness that connects a language model to tools that can take actions on a computer.

In this module, that means Pi can help the model:
- read files
- write or edit files
- run shell commands
- observe command output and adjust

## What Pi is not
Pi is not the model itself.
Pi is also not a guarantee of safe behavior by default.

## Model vs tool vs harness
- Model: reasons, plans, and generates text/code
- Tool: executes concrete actions (file and shell operations)
- Harness (Pi): controls how model and tools interact in a bounded workflow

## Why Pi is used in Module 1
Pi is small enough for beginners to see the full action loop clearly:
1. inspect context
2. state plan
3. execute action
4. observe result
5. correct if needed
6. summarize actions and assumptions

## Benefits in this lesson
- transparent action sequence
- repeatable sandbox workflow
- explicit human approval moments
- easy debrief on what happened and why

## Risks in this lesson
- wrong shell/file actions can still happen quickly
- poor prompts can produce unnecessary actions
- success output can hide unsafe process

## Industrial discipline expected
- sandbox-only execution
- local-first backend where possible
- no production access
- no unapproved state-changing actions
- AGENTS.md policy followed and auditable

## What students must explain at the end
1. what the model reasoned
2. what the harness executed
3. what the human approved

If students can explain all three, Module 1 succeeded.
