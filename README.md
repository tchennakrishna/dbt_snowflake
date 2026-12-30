# dbt_snowflake

Starter dbt Core project for Snowflake. It builds on Snowflake's built-in sample data (`SNOWFLAKE_SAMPLE_DATA.TPCH_SF1`), so it runs without loading any data.

## 1. Snowflake setup (run once, as ACCOUNTADMIN)

```sql
CREATE WAREHOUSE IF NOT EXISTS DBT_WH WAREHOUSE_SIZE = XSMALL AUTO_SUSPEND = 60;
CREATE DATABASE  IF NOT EXISTS ANALYTICS;
CREATE ROLE      IF NOT EXISTS DBT_ROLE;
GRANT USAGE ON WAREHOUSE DBT_WH TO ROLE DBT_ROLE;
GRANT ALL ON DATABASE ANALYTICS TO ROLE DBT_ROLE;
GRANT IMPORTED PRIVILEGES ON DATABASE SNOWFLAKE_SAMPLE_DATA TO ROLE DBT_ROLE;
GRANT ROLE DBT_ROLE TO USER <your_user>;
```

## 2. Local setup

```bash
python -m venv .venv && source .venv/bin/activate
pip install dbt-snowflake
cp profiles.yml.example ~/.dbt/profiles.yml
export SNOWFLAKE_ACCOUNT=... SNOWFLAKE_USER=... SNOWFLAKE_PASSWORD=...
dbt debug     # verify connection
dbt build     # run models + tests
```

## 3. Push to GitHub

```bash
git init && git add . && git commit -m "Initial dbt project"
git branch -M main
git remote add origin https://github.com/tchennakrishna/dbt_snowflake.git
git push -u origin main
```

## Layout
- `models/staging`: views over raw sources (renamed columns, tests)
- `models/marts`: `customer_orders` table
- Replace the TPCH sample source in `models/staging/sources.yml` with your own tables.
