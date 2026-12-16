import os
import sys

from pyspark.sql import SparkSession

def test_spark_session():
    os.environ["PYSPARK_PYTHON"] = sys.executable

    spark = (
        SparkSession.builder
        .appName("SkyPointsSmokeTest")
        .master("local[2]")
        .config("spark.ui.enabled", "false")
        .getOrCreate()
    )

    try:
        df = spark.range(5)
        assert df.count() == 5

    finally:
        spark.stop()


