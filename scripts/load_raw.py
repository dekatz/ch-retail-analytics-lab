import duckdb

def load_raw_tables(
    db_path: str, 
    csv_files: list[str]) -> duckdb.DuckDBPyConnection:
    """Lädt CSV-Dateien aus `data/` als `raw_`-Tabellen in DuckDB."""

    con = duckdb.connect(db_path)

    for csv_path in csv_files:
        table_name = f"raw_{csv_path.rsplit('.', 1)[0]}"   
        con.execute(f"""
            CREATE OR REPLACE TABLE "{table_name}" AS
            SELECT * FROM read_csv_auto('data/{csv_path}')
        """)

        row_count = con.execute(f"SELECT COUNT(*) FROM {table_name}").fetchone()[0]

        if row_count == 0:
            raise ValueError(f"{table_name} hat 0 Zeilen")

    return con

if __name__ == "__main__":
    db_path = "data/lab.duckdb"
    csv_files = ["train.csv", "stores.csv"]

    con = load_raw_tables(db_path=db_path, csv_files=csv_files)

    for csv_path in csv_files:
        table_name = f"raw_{csv_path.rsplit('.', 1)[0]}"
        
        result = con.execute(f"""
            SELECT column_name, min, max, count, null_percentage
            FROM (SUMMARIZE SELECT * FROM {table_name});
            """).fetchdf()
        print(f"--- {table_name} ---")
        print(result.to_string(index=False)) 

    con.close()   