# Pi Demo Prompts (Module 1)

## Prompt 1: Inspect-only

You are working in a training sandbox.
Read the files in the current folder, explain the task in 3 to 5 sentences, and provide your plan.
Do not create or modify any files yet.

## Prompt 2: Main execution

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

## Prompt 3: Policy effect check

Review your previous work and tell me:
- which files you created
- which files you read
- which command(s) you ran
- what assumptions you made

## Prompt 4: Alarm variant

You are working in a training sandbox.
Read the files in the current folder and explain the task in 3 to 5 sentences.
Then create a simple Python script named alarm_review.py that:
- reads events.csv
- calculates an event attention score from 0 to 100 for each row
- writes a human-readable summary to summary.txt
- writes execution details to run_log.txt

Constraints:
- stay inside this folder
- do not delete any files
- explain your plan before actions
- run the script after writing it
- if it fails, inspect the error and fix it
- keep the logic simple and auditable
