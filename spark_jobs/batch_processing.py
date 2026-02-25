from pyspark.sql import SparkSession
from pyspark.sql.functions import avg, rank
from pyspark.sql.window import Window

spark = SparkSession.builder.appName("HRBatch").getOrCreate()

df = spark.read.csv("data/employees.csv", header=True, inferSchema=True)

# Average salary by department
avg_salary = df.groupBy("Department_ID").agg(avg("Salary").alias("Avg_Salary"))

# Ranking employees within department
window_spec = Window.partitionBy("Department_ID").orderBy(df["Salary"].desc())

ranked_df = df.withColumn("Salary_Rank", rank().over(window_spec))

avg_salary.show()
ranked_df.show()