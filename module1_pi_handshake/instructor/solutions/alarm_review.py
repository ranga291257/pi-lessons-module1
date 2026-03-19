import csv
from collections import Counter
from datetime import datetime


def clamp(value, low=0, high=100):
    return max(low, min(high, value))


def priority_penalty(priority):
    mapping = {"LOW": 5, "MEDIUM": 15, "HIGH": 30}
    return mapping.get(priority.upper(), 10)


def score_event(row):
    score = 100.0

    ack_delay_min = int(row["ack_delay_min"])
    repeats = int(row["repeats"])
    interlock_trip = int(row["interlock_trip"])
    priority = row["priority"]

    # Simple and inspectable rules for beginner training use.
    score -= min(40, ack_delay_min * 1.5)
    score -= priority_penalty(priority)
    score -= min(20, repeats * 4)
    if interlock_trip == 1:
        score -= 20

    return int(clamp(round(score)))


def classify(score):
    if score >= 75:
        return "NORMAL"
    if score >= 50:
        return "WATCH"
    return "ACTION"


def main():
    rows = []
    status_counter = Counter()

    with open("events.csv", "r", newline="", encoding="utf-8") as file_in:
        reader = csv.DictReader(file_in)
        for row in reader:
            row["attention_score"] = score_event(row)
            row["status"] = classify(row["attention_score"])
            status_counter[row["status"]] += 1
            rows.append(row)

    with open("summary.txt", "w", encoding="utf-8") as summary:
        summary.write("Alarm/Event Attention Summary\n")
        summary.write("=============================\n\n")
        for row in rows:
            summary.write(
                f'{row["event_id"]} ({row["equipment_tag"]}): '
                f'score={row["attention_score"]}, status={row["status"]}, '
                f'priority={row["priority"]}, ack_delay={row["ack_delay_min"]} min, '
                f'repeats={row["repeats"]}, interlock_trip={row["interlock_trip"]}\n'
            )
        summary.write("\n")
        summary.write(
            f"Totals: NORMAL={status_counter['NORMAL']}, "
            f"WATCH={status_counter['WATCH']}, ACTION={status_counter['ACTION']}\n"
        )

    with open("run_log.txt", "w", encoding="utf-8") as run_log:
        run_log.write(f"Run timestamp: {datetime.now().isoformat()}\n")
        run_log.write("Script: alarm_review.py\n")
        run_log.write(f"Rows processed: {len(rows)}\n")
        run_log.write("Status: success\n")

    print("Done. Created summary.txt and run_log.txt")


if __name__ == "__main__":
    main()
