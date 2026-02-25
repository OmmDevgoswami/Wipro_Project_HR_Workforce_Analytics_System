import streamlit as st
import pandas as pd
import snowflake.connector
import os
from dotenv import load_dotenv

load_dotenv()

conn = snowflake.connector.connect(
    account=os.getenv("SNOWFLAKE_ACCOUNT"),
    user=os.getenv("SNOWFLAKE_USER"),
    password=os.getenv("SNOWFLAKE_PASSWORD"),
    role=os.getenv("SNOWFLAKE_ROLE"),
    warehouse=os.getenv("SNOWFLAKE_WAREHOUSE"),
    database=os.getenv("SNOWFLAKE_DATABASE"),
    schema=os.getenv("SNOWFLAKE_SCHEMA"),
)

query = "SELECT * FROM FACT_WORKFORCE"
df = pd.read_sql(query, conn)

conn.close()

st.title("📊 HR Workforce Analytics Dashboard")

st.markdown("Data source: **Snowflake (HR_ANALYTICS_DB.PUBLIC.FACT_WORKFORCE)**")

with st.expander("🔍 View Raw Data"):
    st.dataframe(df)

st.subheader("💰 Average Salary by Department")

avg_salary = (
    df.groupby("DEPARTMENT_ID")["SALARY"]
    .mean()
    .sort_index()
)

st.bar_chart(avg_salary)
st.subheader("🚪 Attrition Count")
attrition_counts = df["ATTRITION_FLAG"].value_counts()
st.bar_chart(attrition_counts)
st.caption("Built with Python, Snowflake & Streamlit 🚀")