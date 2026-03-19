# Expected Student Questions and Model Answers

## Q1: Why not let the agent run freely if it is faster?
Because speed without boundaries creates risk. In industrial contexts, uncontrolled actions can corrupt data, change configurations, or trigger unsafe workflows.

## Q2: If the script runs successfully, is the task safe?
No. Successful execution only proves function, not governance. We still need bounded scope, command justification, and auditability.

## Q3: What is the practical difference between model and harness?
The model reasons and suggests. The harness decides what can be executed, with what tools, under which rules.

## Q4: Why use AGENTS.md instead of just writing a better prompt?
AGENTS.md provides persistent local policy in the workspace. It improves consistency across prompts and users.

## Q5: Why is local-first preferred in this module?
It reduces data exposure and dependency risk, and aligns with industrial control principles for early-stage adoption.

## Q6: Why forbid package installs?
It keeps runs reproducible, reduces supply-chain risk, and avoids hidden changes during beginner exercises.

## Q7: Why is command explanation required every time?
It forces explicit intent and supports review. If an action cannot be explained clearly, it should not be approved.

## Q8: Could this be used directly on a plant network?
No. This module is a sandbox exercise. Real deployment needs stronger controls, approvals, segmentation, and governance.

## Q9: What is the first state-changing action in this lab?
Usually creating `health_check.py` (or writing output files), not reading files.

## Q10: What should we log for auditability?
At minimum: files read/written, commands run, run timestamp, outcome status, and key assumptions.
