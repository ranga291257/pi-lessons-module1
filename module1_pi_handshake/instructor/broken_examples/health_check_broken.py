import csv


def main():
    # Intentional bug for classroom failure-correction demo:
    # wrong filename should be equipment.csv
    with open("equipments.csv", "r", newline="", encoding="utf-8") as file_in:
        reader = csv.DictReader(file_in)
        rows = list(reader)

    with open("report.txt", "w", encoding="utf-8") as report:
        report.write("Rows loaded: " + str(len(rows)) + "\n")

    print("Done.")


if __name__ == "__main__":
    main()
