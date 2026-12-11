# Retail & Corporate Credit Management Database (Oracle SQL & PL/SQL)

![Oracle Database](https://img.shields.io/badge/Oracle_Database-21c_XE-F80000?style=flat-square&logo=oracle&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL_%26_PL%2FSQL-00758F?style=flat-square)

A relational database schema, financial reporting suite, and automated **PL/SQL trigger** layer built for **Oracle Database 21c**, modeling a lending institution serving both individual (*retail*) and corporate (*legal entity*) borrowers.

---

## Schema Overview

The database enforces strict referential and domain integrity (`PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `CHECK`, `NOT NULL`) across **6 normalized tables**:

| Table | Purpose | Key Constraints |
| :--- | :--- | :--- |
| `clienti_fizice` | Individual borrowers and corporate legal representatives | Unique 13-character `CNP` (`CHECK (LENGTH(cnp) = 13)`) |
| `clienti_juridice` | Corporate borrowers linked to a representative | Unique `CUI`, `fk_reprezentant -> clienti_fizice(id)` |
| `credite` | Retail & corporate loans, principal, term, interest, repaid total | `tip_client IN ('FIZIC', 'JURIDIC')`, positive principal/term |
| `plati` | Loan repayment transactions | `fk_plati_credite -> credite(idcredit)`, `DEFAULT SYSDATE` |
| `garantii` | Individual collateral assets backing a loan | `tip IN ('mobil', 'imobil', 'cec')`, positive valuation |
| `garant_comb` | Materialized per-loan collateral summary & classification | Auto-classified into `'mobil'`, `'imobil'`, `'cec'`, or `'combinat'` |

---

## Automated PL/SQL Triggers & Analytical Queries

- **`trg_actualizare_garant_comb` (`AFTER INSERT OR UPDATE OR DELETE ON garantii`):** Dynamically recomputes total collateral value per loan and classifies multi-asset backing as `'combinat'` when heterogeneous collateral types exist.
- **`trg_actualizare_achitat` (`AFTER INSERT OR UPDATE OR DELETE ON plati`):** Automatically synchronizes the cumulative `achitat` (repaid balance) column in `credite` whenever payment records change.
- **Financial & Risk Reporting (`sql/03_reports_queries.sql`):**
  - Segment-level and total market exposure (`UNION ALL`).
  - Real-time available lending capital calculation using `NVL` aggregation.
  - Cross-exposure detection (individuals holding personal loans while representing corporate borrowers with active loans).
  - Collateral concentration and coverage summaries (`GROUP BY`).

---

## Repository Structure

```text
credit-management-db/
├── sql/
│   ├── 01_schema.sql           # DDL statements & integrity constraints
│   ├── 02_seed_data.sql        # Sample borrowers, loans, payments & collaterals
│   ├── 03_reports_queries.sql  # Analytical & risk reporting SQL queries
│   └── 04_plsql_triggers.sql   # PL/SQL triggers for automated state sync
└── docs/
    └── Credit_Management_Database_Report_RO.pdf  # Full documentation & SQL*Plus outputs
```

---

## Running in Oracle SQL\*Plus / SQL Developer

Execute the scripts in order inside an Oracle 21c session:

```sql
@sql/01_schema.sql
@sql/02_seed_data.sql
@sql/04_plsql_triggers.sql
@sql/03_reports_queries.sql
```
