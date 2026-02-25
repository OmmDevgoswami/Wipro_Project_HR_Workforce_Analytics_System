import os
from extract import extract_data
from transform import transform_data
from load import load_to_snowflake

BASE_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CSV_PATH = os.path.join(BASE_DIR, "data", "employees.csv")

df = extract_data(CSV_PATH)
dim_employee, fact_workforce = transform_data(df)
load_to_snowflake(dim_employee, fact_workforce)

print("ETL completed successfully 🚀")