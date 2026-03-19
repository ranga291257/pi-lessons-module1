# Instructor Notes - Module 1: The Pi Handshake

## Teaching goal
Make students see agent behavior as a governed execution loop, not a chatbot answer.

## Timing options

### 60-minute version
- 0-10: concept briefing
- 10-20: instructor demo
- 20-40: guided lab
- 40-50: error correction exercise
- 50-60: debrief

### 90-minute version
- same core flow as 60-minute version
- +15 min AGENTS.md modification exercise
- +15 min peer review of action logs and agent behavior

## Opening script (direct)
Today you are not learning how to chat with AI.
You are learning how an AI agent acts on a computer.
In industrial work, intelligence is not enough. Control is required.
This module is about seeing and governing the loop.

## Key talking points
- A chatbot returns text. An agent can change state via tools.
- Tool power creates risk.
- Safety starts with scope restriction and auditability.
- Human approval remains mandatory before risky actions.

## Classroom setup checklist
- clean lab folder prepared
- model backend confirmed
- projector machine verified
- one broken run example ready
- no live production or enterprise environment connected

## Pre-class execution checks (WSL)
Run these before students join:
- `instructor/class_start_check.sh`
- optional full validation: `instructor/class_start_check.sh --with-dryrun`

If needed, use:
- `run_module1_dryrun.sh` to execute both lab variants
- `instructor/solutions/reset_lab_state.sh` to clear generated outputs
- `instructor/PI_QUICKSTART_WSL.md` for Pi setup sequence

## Demo script
1. Show lab files.
2. Prompt agent: read files, explain task, present plan before actions.
3. Pause after read-only actions.
4. Ask students:
   - Did the agent inspect or modify?
   - Which actions changed state?
   - Which actions required human trust?

## Guided lab facilitation tips
- Require students to explain each approved shell command.
- If students rush to output, redirect to process trace.
- If logic becomes too complex, reset to auditable baseline.

## Error handling segment
- Introduce one simple defect (syntax error or wrong key name).
- Broken examples are available in `instructor/broken_examples/`.
- Require students to narrate the correction cycle:
  - observe failure
  - inspect error
  - patch code
  - rerun

## Industrial framing reminders
- Unsafe local behavior scales into bigger risk when connected systems exist.
- "Works" is not the same as "safe and governable."
- The run must be reconstructable by another engineer.

## Debrief questions to drive reflection
- Where did the agent help most?
- Where did the human add critical judgment?
- Which command would be unsafe outside a sandbox?
- What changed when AGENTS.md changed?

## Instructor red flags
- student approves commands without reading
- student cannot list file changes and commands run
- student treats output as proof of safety
- student drifts outside workspace boundaries

## Completion criteria for the session
- students can explain model vs harness vs tool
- students can reconstruct the agent loop from their run
- students can explain why boundaries and approvals matter
