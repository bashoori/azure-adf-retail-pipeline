
---

## 🧮 **SQL Files**

### `/sql/create_tables.sql`
```sql
CREATE TABLE Sales_Transactions (
    SaleID INT PRIMARY KEY,
    ProductID INT,
    Quantity INT,
    Price DECIMAL(10,2),
    SaleDate DATE
);

CREATE TABLE Sales_Curated (
    SaleID INT PRIMARY KEY,
    ProductName NVARCHAR(100),
    Category NVARCHAR(50),
    Quantity INT,
    Price DECIMAL(10,2),
    TotalValue AS (Quantity * Price) PERSISTED,
    SaleDate DATE
);
