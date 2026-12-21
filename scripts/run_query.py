import pandas as pd
import duckdb

df = duckdb.sql(open('queries/quick_overview.sql').read()).df()
#df = duckdb.sql(open('queries/promo_lift_by_family.sql').read()).df()
#df = duckdb.sql(open('queries/school_supplies_by_month.sql').read()).df()

with pd.option_context("display.max_rows", None, "display.max_columns", None):
    print(df)