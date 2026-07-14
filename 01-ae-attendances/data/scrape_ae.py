import requests
from bs4 import BeautifulSoup
import re
from datetime import datetime
import os
import psycopg2

#Setting up to fetch the CSV files from the NHS England website
resp = requests.get("https://www.england.nhs.uk/statistics/statistical-work-areas/ae-waiting-times-and-activity/ae-attendances-and-emergency-admissions-2025-26/")
soup = BeautifulSoup(resp.text, "html.parser")
links = soup.find_all("a")

#Setting up to filter only the CSV links and extract month and year from the link text
csv_links = [a for a in links if a.get("href","").endswith(".csv")]
pattern = r"(January|February|March|April|May|June|July|August|September|October|November|December)\s+(\d{4})"
os.makedirs("csv", exist_ok=True)

#Create a dictionary to store CSV URLs with keys as (year, month) tuples
csv_urls = {}
for a in csv_links:
    text = a.get_text()
    href = a.get("href")
    match = re.search(pattern, text)
    if match:
        month_num = datetime.strptime(match.group(1), "%B").month
        year_num = int(match.group(2))
        csv_urls[year_num, month_num] = href

#Download each CSV file and save it locally
for (year, month), url in csv_urls.items():
    filename = f"csv/ae_{year}_{month:02d}.csv"
    resp = requests.get(url)
    with open(filename, "wb") as f:
        f.write(resp.content)
    print("saved", filename)

#Check if all CSV files have the same header as the reference file (March 2026)
with open("csv/ae_2026_03.csv") as f:
    reference_header = f.readline().strip().split(",")
print("reference header:", reference_header)

#Check headers of all downloaded CSV files against the reference header
for (year, month) in sorted(csv_urls.keys()):
    filename = f"csv/ae_{year}_{month:02d}.csv"
    with open(filename) as f:
        header = f.readline().strip().split(",")
    if header != reference_header:
        print("MISMATCH:", filename, header)
    else:
        print("OK:", filename)

# Check last row to see if the org_code is "TOTAL" for each CSV file
for (year, month) in sorted(csv_urls.keys()):
    filename = f"csv/ae_{year}_{month:02d}.csv"
    with open(filename) as f:
        last_line = f.readlines()[-1]
    org_code = last_line.split(",")[1]
    print(year, month, "-> last row org_code:", org_code)

# Load the CSV files into the PostgreSQL database
conn = psycopg2.connect(dbname="nhs_bi")
cur = conn.cursor()
cur.execute("TRUNCATE TABLE ae_monthly")
conn.commit()
cur.execute("SELECT COUNT(*) FROM ae_monthly")
print("count after truncate (expect 0):", cur.fetchone())

for (year, month) in sorted(csv_urls.keys()):
    filename = f"csv/ae_{year}_{month:02d}.csv"
    with open(filename) as f:
        cur.copy_expert("COPY ae_monthly FROM STDIN WITH CSV HEADER", f)
    conn.commit()
    print("loaded", filename)

cur.execute("SELECT COUNT(*) FROM ae_monthly")
print("count after loading all 12 months:", cur.fetchone())

#Use a SQL query to check the number of rows with org_code = 'TOTAL' before cleanup
cur.execute("SELECT COUNT(*) FROM ae_monthly WHERE org_code ILIKE '%total%'")
print("total-row count before cleanup (expect 12):", cur.fetchone())

#Cleanup: Remove rows with org_code = 'TOTAL' from the ae_monthly table
cur.execute("DELETE FROM ae_monthly WHERE org_code = 'TOTAL'")
conn.commit()
cur.execute("SELECT COUNT(*) FROM ae_monthly")
print("final row count after removing TOTAL rows:", cur.fetchone())

cur.close()
conn.close()