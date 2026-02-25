import snowflake.connector
import os
from dotenv import load_dotenv

load_dotenv()

def load_to_snowflake(dim_employee, fact_workforce):
    conn = snowflake.connector.connect(
        account=os.getenv("SNOWFLAKE_ACCOUNT"),
        user=os.getenv("SNOWFLAKE_USER"),
        password=os.getenv("SNOWFLAKE_PASSWORD"),
        role=os.getenv("SNOWFLAKE_ROLE"),
        warehouse=os.getenv("SNOWFLAKE_WAREHOUSE"),
        database=os.getenv("SNOWFLAKE_DATABASE"),
        schema=os.getenv("SNOWFLAKE_SCHEMA"),
    )

    cursor = conn.cursor()

    cursor.execute(f"USE WAREHOUSE {os.getenv('SNOWFLAKE_WAREHOUSE')}")

    for _, row in dim_employee.iterrows():
        cursor.execute(
            "INSERT INTO DIM_EMPLOYEE VALUES (%s,%s,%s,%s,%s,%s,%s,%s)",
            tuple(row)
        )

    for _, row in fact_workforce.iterrows():
        cursor.execute(
            "INSERT INTO FACT_WORKFORCE VALUES (%s,%s,%s,%s,%s,%s,%s,%s,%s,%s)",
            tuple(row)
        )

    conn.commit()
    cursor.close()
    conn.close()