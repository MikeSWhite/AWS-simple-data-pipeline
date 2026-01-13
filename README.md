Healthcare Analytics Data Pipeline on AWS

## Overview
This project implements an end-to-end healthcare analytics data pipeline using AWS services and MySQL. The pipeline ingests public healthcare facility data from the Centers for Medicare & Medicaid Services (CMS), applies data quality and standardization logic, and delivers analytics-ready dimensional models for reporting and analysis.

The architecture follows a Bronze / Silver / Gold pattern commonly used in production data engineering environments.

---

## Dataset
**CMS Hospital General Information Dataset**

This public dataset provides hospital-level metadata including facility identifiers, ownership type, location, and service availability. The data contains no protected health information (PHI) and is suitable for analytics and reporting use cases.

---

## Architecture

Local CSV
↓
AWS S3 (Bronze – raw data)
↓
AWS Glue Crawler (schema inference)
↓
AWS Glue ETL (data cleaning & validation)
↓
AWS S3 (Silver – curated data)
↓
MySQL (Gold – dimensional warehouse)
↓
Analytics Views / BI


---

## Technologies Used
- AWS S3 (object storage)
- AWS Glue (crawler + ETL jobs)
- AWS IAM (least-privilege access)
- MySQL (analytics warehouse)
- SQL (transformations and modeling)

---

## Pipeline Layers

### Bronze Layer (Raw)
- Stores raw CMS CSV files in Amazon S3
- No transformations applied
- Preserves source-of-truth data for reprocessing and auditability

**S3 Structure**
s3://healthcare-data-bronze/hospitals/


---

### Silver Layer (Cleaned & Validated)
- AWS Glue crawler infers schemas
- Glue ETL jobs apply:
  - Column standardization
  - Data type casting
  - Deduplication
  - Data quality validation

**Example Quality Rules**
- Facility ID must not be null
- State must be a valid US state code
- Duplicate facilities removed using deterministic logic

**Output**
s3://healthcare-data-silver/facilities_clean/


---

### Gold Layer (Analytics Warehouse)
Cleaned data is loaded into MySQL and modeled into analytics-ready tables.

**Dimensional Model**
- `dim_facility`
- `dim_location`
- `fact_facility_metrics`

The Gold layer supports reporting use cases such as facility counts by state, ownership trends, and service availability analysis.

---

## Analytics Use Cases
- Distribution of healthcare facilities by state and ownership
- Availability of emergency services across regions
- Year-over-year changes in facility counts
- Geographic coverage analysis for healthcare access

---

## Key Skills Demonstrated
- Cloud-based data ingestion and storage
- Schema discovery using AWS Glue Crawlers
- Data quality enforcement in healthcare datasets
- Dimensional modeling for analytics
- SQL-based transformations and reporting

---

## Future Enhancements
- Integrate additional CMS quality or readmission datasets
- Automate incremental loads
- Add BI dashboards for visualization
