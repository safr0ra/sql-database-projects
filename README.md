# SQL Database Projects

Academic relational database coursework in Oracle APEX (2026).

| Project | Tables | Rows | Views |
|---|---:|---:|---:|
| [Warehouse](01-warehouse/) | 5 | 24 | 0 |
| [Real Estate](02-real-estate/) | 2 | 7 | 3 |
| [Human Resources](03-human-resources/) | 3 | 12 | 3 |
| [SQL Practice](04-sql-practice/) | 1 | 5 | 0 |
| Total | 11 | 48 | 6 |

Packaging inventory, static integrity checks and known limitations are recorded in [QUALITY_AUDIT.md](QUALITY_AUDIT.md).

## Required Oracle environment

- **Engine:** Oracle Database 12c or later, or Oracle APEX on Autonomous Database / [oracleapex.com](https://oracleapex.com)
- **Client:** SQL Workshop, SQL*Plus or SQLcl with UTF-8 support for Cyrillic HR text (`NLS_LANG` / tool encoding must accept UTF-8)
- **Schema:** an empty disposable schema or isolated APEX workspace only
- **Do not** run CREATE/INSERT scripts against an existing populated coursework schema
- **Do not** treat SQLite or PostgreSQL success as proof of Oracle compatibility

## Run

Run each project's numbered scripts in ascending order (`01_` → `02_` → `03_` when present → `04_` → academic scripts). SQL Practice is an independent exported customer-copy snapshot. No GitHub Pages deployment is needed.

## Provenance and limitations

- Table definitions, foreign keys and views are decoded from the APEX DDL export. Original Russian query comments are preserved where possible.
- INSERT scripts are newly generated from the 11 exported CSV snapshots. The older vendor/product population scripts and Task_1 setup are superseded by these snapshots to avoid duplicate rows or stale references. Task_1 verification queries are retained separately.
- Cyrillic HR CSV text was damaged. Department names, education, gender and job titles were recovered from original NC.sql result comments by ID; employee and child names are replaced by synthetic labels. HR result comments containing names were omitted; CREATE VIEW changed to CREATE OR REPLACE VIEW to allow replay after the view script.
- Owner names, phones, apartment and street addresses, customer contacts and email addresses were anonymized. The textbook Michelle Green phonetic-search example is retained because original queries depend on it. Dates, identifiers and numeric values are retained from academic sample data. No raw CSV exports or APEX account/workspace metadata are included.
- The current export lacks order 20008 and has only two order items. Original queries for 20008 are retained; they return no detail rows (COUNT returns zero and SUM returns NULL). Some historical comments describe results from an earlier dataset, not this snapshot.
- No original standalone real-estate practice query script was supplied; the three exported views and newly generated count checks are included instead. CustCopy is a snapshot, not a reconstruction of its original exercise.
- Static consistency checks only; Oracle execution and full query results are not verified. Date-dependent queries use SYSDATE and may change over time.
