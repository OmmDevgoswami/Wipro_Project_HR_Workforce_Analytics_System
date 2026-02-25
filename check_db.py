import sqlite3

conn = sqlite3.connect("workforce.db")
cur = conn.cursor()

print("Dim_Employee:", cur.execute("SELECT COUNT(*) FROM Dim_Employee").fetchone())
print("Fact_Workforce:", cur.execute("SELECT COUNT(*) FROM Fact_Workforce").fetchone())

conn.close()