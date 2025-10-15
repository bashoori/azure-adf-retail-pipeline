import pyodbc

conn = pyodbc.connect(
    'DRIVER={ODBC Driver 18 for SQL Server};SERVER=your-server.database.windows.net;DATABASE=your-db;UID=your-user;PWD=your-password'
)
cursor = conn.cursor()
cursor.execute("SELECT COUNT(*) FROM Sales_Curated")
count = cursor.fetchone()[0]
print(f"✅ Records loaded into Sales_Curated: {count}")
conn.close()
