import csv


def main():
    # Intentional bug for classroom failure-correction demo:
    # wrong column name should be event_id
    with open("events.csv", "r", newline="", encoding="utf-8") as file_in:
        reader = csv.DictReader(file_in)
        rows = list(reader)

    with open("summary.txt", "w", encoding="utf-8") as summary:
        for row in rows:
            summary.write("Event: " + row["eventid"] + "\n")

    print("Done.")


if __name__ == "__main__":
    main()
