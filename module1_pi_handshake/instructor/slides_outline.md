# Module 1 Slides Outline: The Pi Handshake

## Slide 1 - Title and context
- Module 1: The Pi Handshake
- Seeing the agent loop before trusting the agent
- Audience: CS and junior IT/OT learners

## Slide 2 - Why this matters in industry
- Capability is not control
- Unsafe automation can impact data integrity and operations workflows
- Industrial baseline: bounded, auditable, human-supervised actions

## Slide 3 - Learning objectives
- model vs tool vs harness
- plan -> tool call -> observe -> correct
- run in sandbox safely
- explain human approval role

## Slide 4 - Key definitions
- Model: reasoning and text generation
- Tool: concrete capability (read, edit, run)
- Harness: policy + execution boundary around model and tools

## Slide 5 - Agent loop visual
1. Inspect context
2. Propose plan
3. Execute one action
4. Observe output/errors
5. Correct and verify
6. Summarize for audit

## Slide 6 - Safety rules for this module
- Work only in lab folder
- No delete/system-altering commands
- No internet tasks unless explicitly allowed
- Every shell action must be explainable

## Slide 7 - Lab scenario
- Reliability engineer mock task
- Input: `equipment.csv`
- Output: `health_check.py`, `report.txt`, `run_log.txt`
- Goal: observe agent discipline, not optimize analytics

## Slide 8 - AGENTS.md as local policy
- Local rules shape behavior
- Lightweight governance mechanism
- Students must verify policy effect in behavior

## Slide 9 - Instructor demo flow (10 min)
- Show files (`README.md`, `AGENTS.md`, data file)
- Prompt for inspect + plan only
- Pause and discuss what happened vs what did not happen

## Slide 10 - Instructor readiness check (pre-class)
- Run `instructor/class_start_check.sh`
- Optional full run: `instructor/class_start_check.sh --with-dryrun`
- Confirm tools, files, and sandbox outputs before students start

## Slide 11 - Guided lab flow (20 min)
- Students run bounded prompt
- Agent writes script and executes
- Students observe command justification and corrections

## Slide 12 - Error correction loop (10 min)
- Introduce small bug
- Observe inspect -> edit -> rerun cycle
- Discuss why this loop must be transparent

## Slide 13 - Debrief prompts
- What did model reason?
- What did harness execute?
- What did human approve?

## Slide 14 - Assessment rubric
- conceptual understanding
- safe execution discipline
- technical completion
- auditability and explanation

## Slide 15 - Extension activity
- Add AGENTS.md rule: list intended files before writing code
- Rerun or review prior work
- Compare behavior before/after rule

## Slide 16 - Close-out message
- First industrial truth: useful is not the same as governed
- Next modules: stronger guardrails and policy enforcement
