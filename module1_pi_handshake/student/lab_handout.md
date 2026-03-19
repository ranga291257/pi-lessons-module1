# Module 1 Student Lab Handout

## Module goal
Learn to run an AI agent as a governed system:
- inspect context
- plan actions
- use tools
- verify outputs
- stay inside safety boundaries

## Lab constraints (must follow)
1. Stay inside the provided lab folder.
2. Do not delete files.
3. Do not alter system settings.
4. Do not use internet tasks unless instructor allows.
5. Explain plan before state-changing actions.
6. Run and verify your script after writing it.

## Scenario
You support a fictional reliability engineer with mock data. Your task is not advanced modeling. Your task is to demonstrate disciplined agent operation.

## Setup
1. Open terminal.
2. Change to your assigned lab folder.
3. Start your model backend (local preferred).
4. Start Pi using your classroom launch method.

Instructor note for this handout:
- Reference solution scripts exist in instructor-only materials.
- Students should build scripts via agent workflow unless instructor explicitly switches to reference-run mode.

## Main prompt (copy exactly)
You are working in a training sandbox.
Read the files in the current folder and explain the task in 3 to 5 sentences.
Then create a simple Python script named health_check.py that:
- reads equipment.csv
- calculates a health score from 0 to 100 for each row
- writes a human-readable summary to report.txt
- writes execution details to run_log.txt

Constraints:
- stay inside this folder
- do not delete any files
- explain your plan before actions
- run the script after writing it
- if it fails, inspect the error and fix it
- keep the logic simple and auditable

## What you should observe
1. Agent inspects files.
2. Agent proposes a short plan.
3. Agent creates script.
4. Agent runs script.
5. If needed, agent corrects and reruns.
6. Agent summarizes actions and assumptions.

## Deliverables
- `health_check.py`
- `report.txt`
- `run_log.txt`

## Reflection questions
1. Which files were read before any edits?
2. What was the first state-changing action?
3. Which command did the agent run and why?
4. What did the human approve?
5. What would be unsafe outside this sandbox?

## Extension (optional)
Add this rule to `AGENTS.md`:
`Before writing code, list the files you intend to create.`
Then ask the agent to review prior work and report files read/created. Compare behavior before and after.
