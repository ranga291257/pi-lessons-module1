# Pi Quickstart (WSL Ubuntu)

Use this before class to verify Pi is runnable in your WSL environment.

## 1) Check prerequisites

```bash
python3 --version
node --version
npm --version
```

## 2) Install Pi CLI

```bash
npm install -g @mariozechner/pi-coding-agent
```

## 3) Prepare local-first model backend

Use your classroom standard backend. Local is preferred for this module.

- If using Ollama, start the Ollama service first
- Ensure at least one model is available before launching Pi

## 4) Move into lab folder

```bash
cd /home/ranga/projects/pi-lessons/module1_pi_handshake/lab_equipment
```

## 5) Start Pi

Run the standard launch command your class environment uses. Keep that command fixed for all students to avoid setup drift.

## 6) Demo prompt sequence

Use prompts from:

- `instructor/prompts/pi_demo_prompts.md`

Start with inspect-only prompt, then full task prompt.

## 7) Safety checklist before teaching

- Confirm the agent stays inside the current lab folder
- Confirm the agent explains plan before actions
- Confirm no package installs, no internet actions, and no delete commands
