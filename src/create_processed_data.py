from pathlib import Path
import duckdb

query = Path("sql/build_features.sql").read_text(encoding="utf-8")
con = duckdb.connect()
con.execute(f"COPY ({query}) TO 'data/processed/app_bureau.parquet' (FORMAT PARQUET)")