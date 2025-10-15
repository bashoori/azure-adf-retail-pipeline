# 🧩 Azure Data Factory Retail ETL Pipeline

## 📌 Project Overview
This project demonstrates an end-to-end data pipeline built with **Azure Data Factory** to move and transform data from:
- On-prem SQL Server (simulated)
- Flat files in Azure Blob Storage  
into **Azure Data Lake** and **Azure SQL Database**.

## ⚙️ Architecture
![Architecture](images/ADF.png)

**Data Flow:**
```
[On-prem SQL Server]
│
▼
[Azure Data Factory]
│
┌──────┴────────┐
▼ ▼
[Azure Data Lake] [Azure SQL Database]
```
(Bronze/Silver/Gold) (Curated Tables)

---

## 🧱 Components

| Component | Purpose |
|------------|----------|
| **Azure Data Factory** | ETL orchestration, pipeline automation |
| **Azure SQL Database** | Source + final curated data |
| **Azure Blob Storage** | Input CSV files |
| **Azure Data Lake Gen2** | Raw → Curated → Analytics zones |
| **Azure Monitor** | Track pipeline runs and alerts |
| **GitHub Codespaces** | Store SQL/Python scripts & documentation |

---

## 🚀 Pipeline Steps

1. **Extract** data from:
   - SQL table (`Sales_Transactions`)
   - CSV file (`Product_Master.csv`)
2. **Transform** and join in **ADF Data Flow**
3. **Load** curated data into `Sales_Curated` in Azure SQL
4. **Log** pipeline status in `ETL_Log`
5. **Trigger** daily runs via ADF Scheduler

---

## ⚙️ Example Data

### SQL Table – `Sales_Transactions`
| SaleID | ProductID | Quantity | Price | SaleDate |
|--------|------------|----------|--------|----------|
| 1 | 100 | 2 | 19.99 | 2024-09-21 |
| 2 | 101 | 1 | 39.99 | 2024-09-22 |

### CSV File – `Product_Master.csv`
| ProductID | ProductName | Category | Cost |
|------------|--------------|-----------|------|
| 100 | Coffee Mug | Kitchen | 9.99 |
| 101 | Laptop Stand | Office | 19.99 |

### Output Table – `Sales_Curated`
| SaleID | ProductName | Category | Quantity | Price | TotalValue | SaleDate |
|--------|--------------|----------|----------|--------|-------------|----------|

---

## 🧠 Parameterization

- `SourceTableName`
- `TargetTableName`
- `FileName`
- `FolderPath`
- `RunDate`

---

## 🪄 Monitoring & Logging

The pipeline logs each run in `ETL_Log` using a stored procedure:

```sql
INSERT INTO ETL_Log (PipelineName, Status, RunDate)
VALUES (@pipelineName, @status, GETDATE());
```



## 🧱 Components
- **ADF Pipelines:** Parameterized, modular ETL framework  
- **Data Lake:** Bronze → Silver → Gold zones  
- **Azure SQL DB:** Stores curated, analytics-ready data  
- **Monitoring:** Logging via ETL_Log table, email alerts on failure  

## 🚀 Pipeline Steps
1. Extract data from SQL + CSV
2. Transform & join in ADF Data Flow
3. Load to Azure SQL Database
4. Log pipeline status & trigger notifications

## 💻 Technologies
Azure Data Factory · Azure SQL Database · Azure Data Lake Gen2 · SQL · Python · GitHub

## 📂 Repository Structure
```
azure-adf-retail-pipeline/
│
├── README.md
├── /sql
│   ├── create_tables.sql
│   └── etl_log.sql
├── /data
│   ├── Product_Master.csv
│   └── sample_export.csv
├── /adf_pipeline_json
│   └── retail_etl_pipeline.json
├── /images
│   └── architecture_diagram.png
└── /scripts
    └── data_validation.py
```
## 🧠 Learning Goals
- Build parameterized ADF pipelines  
- Handle error & monitoring  
- Automate data refresh using triggers  

---

> **Author:** [Bita Ashoori](https://bashoori.github.io/portfolio)  
> **Keywords:** Azure Data Factory · ETL · Cloud Data Engineering · SQL · ADF Pipelines
