# Instructor Speaker Notes (Module 1)

## 2-minute class opening (readable script)
Today we are not learning chatbot usage.
We are learning controlled agent behavior in a sandbox.

Pi connects a model to tools that can take actions.
That power is useful, but it adds risk.
So our focus is control, boundaries, and auditability.

During this session, track three things:
1. what the model reasoned
2. what the harness executed
3. what the human approved

If an action cannot be explained, do not approve it.

## Slide 1 to 4 short speaking cues
- Slide 1: This module is about governed actions, not chat quality
- Slide 2: In industrial contexts, control quality matters as much as output quality
- Slide 3: The objective is understanding the loop plus safe execution behavior
- Slide 4: Model thinks, tools act, harness controls

## 10-minute demo script
### Minute 0-1
- Open the lab folder and frame the objective: observe process, not only result

### Minute 1-2
- Show `README.md` and `AGENTS.md`
- Emphasize local policy and bounded workspace

### Minute 2-4
- Run inspect-only prompt from `instructor/prompts/pi_demo_prompts.md`
- Ask class: inspect vs modify?

### Minute 4-7
- Run the main task prompt
- Observe plan, create, execute, and summarize steps

### Minute 7-8
- Validate output files and run log

### Minute 8-9
- Optional: introduce one intentional error and rerun the correction loop

### Minute 9-10
- Ask debrief triad:
  - what model reasoned?
  - what harness executed?
  - what human approved?

## 1-minute class close (readable script)
Today you saw the core industrial truth:
capability is not control.

A working script is useful, but governed behavior is what makes it deployable.
If you can reconstruct reasoning, execution, and approval, you have the right engineering foundation.
