import pandas as pd
import sqlite3

# Load the cleaned/transformed CSV
df = pd.read_csv('data/Ecommerce_Sales_Cleaned.csv')

# Create (or connect to) a SQLite database file
conn = sqlite3.connect('data/ecommerce.db')

# Dump the dataframe into a single staging table
df.to_sql('orders_raw', conn, if_exists='replace', index=False)

print("Loaded", len(df), "rows into orders_raw table inside data/ecommerce.db")

conn.close()