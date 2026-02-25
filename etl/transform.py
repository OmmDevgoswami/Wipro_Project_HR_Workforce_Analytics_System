# def transform_data(df):
#     df = df.dropna()
#     df['Salary'] = df['Salary'].astype(float)
#     df['Bonus'] = df['Bonus'].fillna(0)
#     df['Attrition_Flag'] = df['Attrition_Flag'].map({'Yes': True, 'No': False})
#     return df

def transform_data(df):
    df = df.copy()  # ✅ fixes SettingWithCopyWarning

    df["Salary"] = df["Salary"].astype(float)
    df["Bonus"] = df["Bonus"].fillna(0)
    df["Attrition_Flag"] = df["Attrition_Flag"].map({"Yes": 1, "No": 0})

    # 🔹 Dimension table
    dim_employee = df[
        ["Employee_ID", "Name", "Gender", "Age", "Education", "Hire_Date",
         "Department_ID", "Location_ID"]
    ]

    # 🔹 Fact table
    fact_workforce = df[
        ["Employee_ID", "Department_ID", "Location_ID", "Date_ID",
         "Salary", "Bonus", "Overtime_Hours",
         "Performance_Score", "Absenteeism_Days", "Attrition_Flag"]
    ]

    return dim_employee, fact_workforce