# Run in WSL Ubuntu (Instructor Guide)

This guide uses WSL Ubuntu terminal commands and keeps all execution inside the module sandbox.

## 0) Prerequisites
- Python 3 available: `python3 --version`
- Module folder exists: `/home/ranga/projects/pi-lessons/module1_pi_handshake`

## 1) Equipment variant (`health_check.py`)

### Copy reference script into lab folder
```bash
cp /home/ranga/projects/pi-lessons/module1_pi_handshake/instructor/solutions/health_check.py \
   /home/ranga/projects/pi-lessons/module1_pi_handshake/lab_equipment/health_check.py
```

### Run
```bash
cd /home/ranga/projects/pi-lessons/module1_pi_handshake/lab_equipment
python3 health_check.py
```

### Verify outputs
```bash
ls report.txt run_log.txt health_check.py
```

## 2) Alarm/event variant (`alarm_review.py`)

### Copy reference script into lab folder
```bash
cp /home/ranga/projects/pi-lessons/module1_pi_handshake/instructor/solutions/alarm_review.py \
   /home/ranga/projects/pi-lessons/module1_pi_handshake/lab_alarm/alarm_review.py
```

### Run
```bash
cd /home/ranga/projects/pi-lessons/module1_pi_handshake/lab_alarm
python3 alarm_review.py
```

### Verify outputs
```bash
ls summary.txt run_log.txt alarm_review.py
```

## 3) Safety reminders for class
- stay inside module lab folders
- no `sudo`, no deletes, no package installs
- no internet-dependent tasks unless explicitly approved
- require students to explain each command before running it
