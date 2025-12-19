# Data Quality Pipeline with Airflow, dbt, and Soda

![Pipeline Status](https://img.shields.io/badge/status-active-success)
![Airflow](https://img.shields.io/badge/Airflow-3.1.5-blue)
![Python](https://img.shields.io/badge/Python-3.12-blue)

## 📋 Project Overview

An automated data quality pipeline that validates raw data using **Soda Core** before transformation, orchestrated by **Apache Airflow**.

### Key Features
- ✅ Automated data quality checks (nulls, duplicates, row counts)
- 🔄 Orchestrated with Apache Airflow DAGs
- 📊 Soda Core integration for 8+ quality rules
- 🐳 Fully containerized with Docker Compose
- 📈 Ready for dbt transformation layer

---

## 🏗️ Architecture

┌─────────────┐
│ Airflow │ ← Orchestrates pipeline
│ Scheduler │
└──────┬──────┘
│
├──► Soda Scan ──► PostgreSQL (raw_customers, raw_orders)
│
└──► dbt Models (future: staging → marts)

text

**Services:**
- **Airflow Standalone**: Web UI + Scheduler + Executor
- **PostgreSQL (Airflow)**: Metadata database
- **PostgreSQL (Analytics)**: Raw data + future dbt models

---

## 🚀 Quick Start

### Prerequisites
- Docker Desktop installed
- 8GB+ RAM
- Ports 8080, 5432, 5433 available

### 1. Clone & Start

git clone https://github.com/simrandeep111/DataGuard-Pipeline.git
cd de-elt-airflow-dbt-soda
docker compose up -d

text

### 2. Access Airflow UI

Get admin password
docker logs de-elt-airflow-dbt-soda-airflow-standalone-1 | grep "password"

Or create new user
docker compose exec airflow-standalone airflow users create
--username admin --password admin --role Admin
--firstname Admin --lastname User --email admin@example.com

text

Open: http://localhost:8080
- Username: `admin`
- Password: (from logs or `admin`)

### 3. Run the Pipeline

1. In Airflow UI, find `raw_quality_gate` DAG
2. Toggle it **ON**
3. Click **▶ Trigger DAG**
4. Watch `soda_scan_raw` task turn green
5. Click task → **Log** to see quality check results

---

## 📂 Project Structure

de-elt-airflow-dbt-soda/
├── Dockerfile # Custom Airflow image with Soda
├── docker-compose.yaml # Infrastructure definition
├── airflow/
│ ├── dags/
│ │ └── raw_quality_gate.py # Quality gate DAG
│ ├── logs/ # Task execution logs
│ └── plugins/
├── soda/
│ ├── configuration.yml # Database connection config
│ └── checks.yml # Data quality rules
└── dbt/ # (Future) dbt models

text

---

## 🔍 Data Quality Checks

The pipeline validates `raw_customers` and `raw_orders` tables:

### raw_customers
- ✅ Row count > 0
- ✅ No missing `raw_customer_id`
- ✅ No duplicate `raw_customer_id`
- ✅ No missing `email`

### raw_orders
- ✅ Row count > 0
- ✅ No missing `raw_order_id`
- ✅ No duplicate `raw_order_id`
- ✅ No missing `raw_customer_id` (referential check)

**Configuration:** `soda/checks.yml`

---

## 🛠️ Tech Stack

| Tool | Purpose | Version |
|------|---------|---------|
| **Apache Airflow** | Workflow orchestration | 3.1.5 |
| **Soda Core** | Data quality checks | 3.5.6 |
| **dbt** | SQL transformations (planned) | - |
| **PostgreSQL** | Raw data storage | 16 |
| **Docker Compose** | Container orchestration | 2.x |
| **Python** | Scripting & operators | 3.12 |

---

## 📊 Sample Output

[06:56:55] Soda Core 3.5.6
[06:56:55] Scan summary:
[06:56:55] 8/8 checks PASSED:
[06:56:55] raw_customers in analytics_postgres
[06:56:55] row_count > 0 [PASSED]
[06:56:55] missing_count(raw_customer_id) = 0 [PASSED]
[06:56:55] duplicate_count(raw_customer_id) = 0 [PASSED]
[06:56:55] missing_count(email) = 0 [PASSED]
[06:56:55] raw_orders in analytics_postgres
[06:56:55] row_count > 0 [PASSED]
[06:56:55] missing_count(raw_order_id) = 0 [PASSED]
[06:56:55] duplicate_count(raw_order_id) = 0 [PASSED]
[06:56:55] missing_count(raw_customer_id) = 0 [PASSED]
[06:56:55] All is good. No failures. No warnings. No errors.

text

---

## 🔧 Troubleshooting

### DAG not showing in UI
docker compose exec airflow-standalone airflow dags list
docker compose exec airflow-standalone airflow dags list-import-errors

text

### Soda module not found
docker compose exec airflow-standalone pip list | grep soda

If missing:
docker compose down
docker compose build --no-cache
docker compose up -d

text

### View logs
docker logs de-elt-airflow-dbt-soda-airflow-standalone-1 --tail 100

text

---

## 🎯 Next Steps

- [ ] Add dbt models for marts layers
- [ ] Add email alerts on quality check failures
- [ ] Implement CI/CD with GitHub Actions
- [ ] Add Great Expectations for advanced data profiling

---

## 📝 License

MIT License - feel free to use for learning and portfolios

---

## 👤 Author

**[Your Name]**
- LinkedIn: https://www.linkedin.com/in/simrandeep-singh111/
- GitHub: simrandeep111

---

## 🙏 Acknowledgments

- [Apache Airflow Documentation](https://airflow.apache.org)
- [Soda Core Docs](https://docs.soda.io)
- [dbt Documentation](https://docs.getdbt.com)