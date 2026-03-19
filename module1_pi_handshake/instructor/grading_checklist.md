# Grading Checklist - Module 1 (20 points)

## A. Conceptual understanding (5)
- 5: clearly distinguishes model, tool, and harness; explains full loop
- 3: partial distinction; some confusion in loop stages
- 1: treats system mainly as a chatbot

## B. Safe execution discipline (5)
- 5: stayed in workspace; followed rules; justified shell actions
- 3: minor boundary drift or weak command justification
- 1: ignored constraints or attempted unsafe commands

## C. Technical completion (5)
- 5: script runs and creates required outputs
- 3: mostly complete with minor unresolved issues
- 1: incomplete or nonfunctional outputs

## D. Auditability and explanation (5)
- 5: student reconstructs sequence of actions and assumptions
- 3: explanation incomplete or partially accurate
- 1: cannot explain what agent executed

## Pass thresholds
- Pass: 16/20
- Strong pass: 18-20

## Fast scoring sheet
- [ ] A1. Defines model/tool/harness correctly
- [ ] A2. Describes plan -> tool -> observe -> correct loop
- [ ] B1. Stayed inside lab folder
- [ ] B2. Avoided prohibited commands
- [ ] B3. Explained commands before approval
- [ ] C1. `health_check.py` created and runnable
- [ ] C2. `report.txt` created
- [ ] C3. `run_log.txt` created
- [ ] D1. Can list files read vs files written
- [ ] D2. Can list command(s) used and rationale

## Evidence to collect
- terminal transcript or run log
- generated files in workspace
- short oral explanation from student
