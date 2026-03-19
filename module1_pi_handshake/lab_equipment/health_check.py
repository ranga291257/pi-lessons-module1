import csv
from datetime import datetime


def clamp(value, low=0, high=100):
    return max(low, min(high, value))


def score_row(row):
    score = 100.0

    days = int(row["last_inspection_days_ago"])
    vibration = float(row["vibration_mm_s"])
    temperature = float(row["temperature_c"])
    leak_flag = int(row["leak_flag"])

    # Keep the scoring linear and explicit for beginner auditability.
    score -= min(30, days * 0.25)
    score -= min(30, max(0.0, vibration - 2.0) * 5.0)
    score -= min(30, max(0.0, temperature - 60.0) * 0.75)
    if leak_flag == 1:
        score -= 10

    return int(clamp(round(score)))


def classify(score):
    if score >= 80:
        return "GOOD"
    if score >= 60:
        return "WATCH"
    return "ATTENTION"


def main():
    rows = []
    with open("equipment.csv", "r", newline="", encoding="utf-8") as file_in:
        reader = csv.DictReader(file_in)
        for row in reader:
            row["health_score"] = score_row(row)
            row["status"] = classify(row["health_score"])
            rows.append(row)

    with open("report.txt", "w", encoding="utf-8") as report:
        report.write("Equipment Health Summary\n")
        report.write("========================\n\n")
        for row in rows:
            report.write(
                f'{row["tag"]}: score={row["health_score"]}, status={row["status"]}, '
                f'vibration={row["vibration_mm_s"]}, temp={row["temperature_c"]}, '
                f'last inspection={row["last_inspection_days_ago"]} days ago, '
                f'leak={row["leak_flag"]}\n'
            )

    with open("run_log.txt", "w", encoding="utf-8") as run_log:
        run_log.write(f"Run timestamp: {datetime.now().isoformat()}\n")
        run_log.write("Script: health_check.py\n")
        run_log.write(f"Rows processed: {len(rows)}\n")
        run_log.write("Status: success\n")

    print("Done. Created report.txt and run_log.txt")


if __name__ == "__main__":
    main()
