from pyspark.sql import SparkSession

spark = SparkSession.builder.appName("HRStreaming").getOrCreate()

stream_df = spark.readStream \
    .format("csv") \
    .option("header", True) \
    .schema("Employee_ID INT, Login_Time STRING") \
    .load("stream_data/")

query = stream_df.writeStream \
    .format("console") \
    .start()

query.awaitTermination()