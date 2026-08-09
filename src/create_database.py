import pandas as pd
import sqlite3

df = pd.read_csv("data/recruitment_data.csv")

conn = sqlite3.connect("data/recruitment.db")

df.to_sql("recruitment_data", conn, if_exists="replace", index=False)

conn.close()

print("Database created successfully!")