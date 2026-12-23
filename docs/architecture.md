# Architecture

```mermaid
flowchart LR
    A[CSV files] --> B[AWS S3 src/]
    B -->|COPY INTO| C[Bronze: raw tables]
    C -->|dbt| D[Silver: cleaned views]
    D -->|dbt SCD1| E[Gold: date and store dimensions]
    D -->|dbt snapshot SCD2| F[Gold: fact snapshot]
    F -->|dbt| G[Gold: walmart_fact_table]
    E --> H[Python reports]
    G --> H
```