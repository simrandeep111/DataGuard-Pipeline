from datetime import datetime
from airflow import DAG
from airflow.providers.standard.operators.bash import BashOperator

with DAG(
    dag_id="raw_quality_gate",
    start_date=datetime(2025, 1, 1),
    schedule=None,
    catchup=False,
    tags=["quality", "soda", "raw"],
) as dag:

    soda_scan_raw = BashOperator(
        task_id="soda_scan_raw",
        bash_command=(
            "python -m soda scan "
            "-d analytics_postgres "
            "-c /opt/airflow/soda/configuration.yml "
            "/opt/airflow/soda/checks.yml"
        ),
    )
