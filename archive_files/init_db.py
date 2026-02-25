import sqlite3

conn = sqlite3.connect("workforce.db")
cursor = conn.cursor()

schema_sql = """
CREATE TABLE IF NOT EXISTS Dim_Department (
    Department_ID INTEGER PRIMARY KEY,
    Department_Name TEXT,
    Manager TEXT
);

CREATE TABLE IF NOT EXISTS Dim_Location (
    Location_ID INTEGER PRIMARY KEY,
    City TEXT,
    State TEXT,
    Country TEXT
);

CREATE TABLE IF NOT EXISTS Dim_Employee (
    Employee_ID INTEGER PRIMARY KEY,
    Name TEXT,
    Gender TEXT,
    Age INTEGER,
    Education TEXT,
    Hire_Date DATE,
    Department_ID INTEGER,
    Location_ID INTEGER
);

CREATE TABLE IF NOT EXISTS Fact_Workforce (
    Employee_ID INTEGER,
    Department_ID INTEGER,
    Location_ID INTEGER,
    Date_ID DATE,
    Salary REAL,
    Bonus REAL,
    Overtime_Hours REAL,
    Performance_Score REAL,
    Absenteeism_Days INTEGER,
    Attrition_Flag INTEGER
);
"""

cursor.executescript(schema_sql)
conn.commit()
conn.close()

print("Database & tables created successfully ✅")