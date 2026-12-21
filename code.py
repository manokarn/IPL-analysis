import csv

with open("ipl_male_csv/1422119.csv", "r") as file:
    reader = csv.reader(file)

    for row in reader:
        print(row)