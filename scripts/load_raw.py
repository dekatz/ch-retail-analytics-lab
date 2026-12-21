import duckdb

con = duckdb.connect("data/lab.duckdb")

csv_files = ["train.csv", "stores.csv"]

for csv_path in csv_files:
    table_name = f"raw_{csv_path.rsplit('.', 1)[0]}"   
    con.execute(f"""
        CREATE OR REPLACE TABLE "{table_name}" AS
        SELECT * FROM read_csv_auto('data/{csv_path}')
    """)


for csv_path in csv_files:
    table_name = f"raw_{csv_path.rsplit('.', 1)[0]}"
    result = con.execute(f"""
        SELECT column_name, min, max, count, null_percentage
        FROM (SUMMARIZE SELECT * FROM {table_name});
        """).fetchdf()
    print(f"--- {table_name} ---")
    print(result.to_string(index=False)) 


con.close()   