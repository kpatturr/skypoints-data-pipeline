import os
from pathlib import Path

import psycopg
import pytest
from dotenv import load_dotenv


def test_database_connection():
    project_root = Path(__file__).resolve().parents[1]

    load_dotenv(project_root / ".env")

    if not os.getenv("DB_PASSWORD"):
        pytest.skip("Database credentials not configured")

    with psycopg.connect(
        host=os.getenv("DB_HOST"),
        port=os.getenv("DB_PORT"),
        dbname=os.getenv("DB_NAME"),
        user=os.getenv("DB_USER"),
        password=os.getenv("DB_PASSWORD"),
        connect_timeout=5
    ) as conn:

        with conn.cursor() as cursor:
            cursor.execute(
                "SELECT current_database(), current_user;"
            )

            database, user = cursor.fetchone()

            assert database == "skypoints_db"
            assert user == "skypoints_app"