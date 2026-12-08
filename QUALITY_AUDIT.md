# Quality Audit Report

**Repository:** `sql-database-projects`  
**Audit date:** 8 December 2026 (Europe/Tallinn)  
**Scope:** Static review of academic Oracle SQL coursework packaging  
**Runtime execution:** Not performed — no compatible Oracle Database / SQL*Plus / SQLcl client was available in the audit environment. SQLite/PostgreSQL were not used as substitutes.

This audit preserves original academic SQL, Russian comments and university-level techniques. Missing academic data (notably order `20008`) is documented, not invented. Schema redesign was out of scope.

---

## 1. Repository inventory

### Expected layout

Four academic sections are present:

| Section | Path | Role |
|---|---|---|
| Warehouse | `01-warehouse/` | Vendors, products, customers, orders |
| Real Estate | `02-real-estate/` | Owners, apartments, views |
| Human Resources | `03-human-resources/` | Departments, employees, children, views |
| SQL Practice | `04-sql-practice/` | Independent `CUSTCOPY` snapshot |

### File inventory (23 expected packaged files)

Before this audit, the tree contained **22** tracked content files and **no** root `.gitignore`.

| # | Path | Status |
|---:|---|---|
| 1 | `README.md` | Present |
| 2 | `.gitignore` | **Was missing — added in this audit** |
| 3 | `01-warehouse/README.md` | Present |
| 4 | `01-warehouse/01_create_tables.sql` | Present |
| 5 | `01-warehouse/02_insert_data.sql` | Present |
| 6 | `01-warehouse/04_verify.sql` | Present |
| 7 | `01-warehouse/05_academic_queries.sql` | Present |
| 8 | `01-warehouse/06_original_schema_checks.sql` | Present |
| 9 | `02-real-estate/README.md` | Present |
| 10 | `02-real-estate/01_create_tables.sql` | Present |
| 11 | `02-real-estate/02_insert_data.sql` | Present |
| 12 | `02-real-estate/03_views.sql` | Present |
| 13 | `02-real-estate/04_verify.sql` | Present |
| 14 | `03-human-resources/README.md` | Present |
| 15 | `03-human-resources/01_create_tables.sql` | Present |
| 16 | `03-human-resources/02_insert_data.sql` | Present |
| 17 | `03-human-resources/03_views.sql` | Present |
| 18 | `03-human-resources/04_verify.sql` | Present |
| 19 | `03-human-resources/05_academic_queries.sql` | Present |
| 20 | `04-sql-practice/README.md` | Present |
| 21 | `04-sql-practice/01_create_tables.sql` | Present |
| 22 | `04-sql-practice/02_insert_data.sql` | Present |
| 23 | `04-sql-practice/04_verify.sql` | Present |

`QUALITY_AUDIT.md` is an audit deliverable and is **not** counted in the 23 expected coursework files.

Numbering gaps (`03_*` absent in warehouse and SQL Practice) match projects that have no view scripts.

---

## 2. Database structure

### Counts (confirmed)

| Object | Expected | Observed | Result |
|---|---:|---:|---|
| Tables | 11 | 11 | Pass |
| Views | 6 | 6 | Pass |
| Foreign keys | 7 | 7 | Pass |
| Dataset rows | 48 | 48 | Pass |

### Tables

1. `VENDORS`
2. `PRODUCTS`
3. `CUSTOMERS`
4. `ORDERS`
5. `ORDERITEMS`
6. `OWNERS`
7. `APARTMENTS`
8. `DEPARTMENTS`
9. `EMPLOYEES`
10. `CHILDREN`
11. `CUSTCOPY`

### Views

**Real estate**

1. `APARTMENTOWNERSHIP`
2. `ONEROOMOWNERS`
3. `TWOROOMAPARTMENTS`

**Human resources**

4. `CHILDLESSEMPLOYEES`
5. `DEPARTMENTEMPLOYEES`
6. `EDUCATIONLEVELS`

HR academic queries recreate the same three views with `CREATE OR REPLACE VIEW` (non-`FORCE` / non-`EDITIONABLE` form). That is intentional coursework repetition, not a missing object.

### Foreign keys

1. `PRODUCTS.VEND_ID` → `VENDORS.VEND_ID`
2. `ORDERS.CUST_ID` → `CUSTOMERS.CUST_ID`
3. `ORDERITEMS.ORDER_NUM` → `ORDERS.ORDER_NUM`
4. `ORDERITEMS.PROD_ID` → `PRODUCTS.PROD_ID`
5. `APARTMENTS.OWN_ID` → `OWNERS.OWN_ID`
6. `EMPLOYEES.DEPT_ID` → `DEPARTMENTS.DEPT_ID`
7. `CHILDREN.EMP_ID` → `EMPLOYEES.EMP_ID`

### Primary keys and constraints

| Table | Primary key | Notable constraints |
|---|---|---|
| `VENDORS` | `PK_VENDORS (VEND_ID)` | `VEND_NAME NOT NULL` |
| `PRODUCTS` | `PK_PRODUCTS (PROD_ID)` | `VEND_ID`, `PROD_NAME`, `PROD_PRICE NOT NULL` |
| `CUSTOMERS` | `PK_CUSTOMERS (CUST_ID)` | `CUST_NAME NOT NULL` |
| `ORDERS` | `PK_ORDERS (ORDER_NUM)` | `ORDER_DATE`, `CUST_ID NOT NULL` |
| `ORDERITEMS` | `PK_ORDERITEMS (ORDER_NUM, ORDER_ITEM)` | All business columns `NOT NULL` |
| `OWNERS` | unnamed PK (`OWN_ID`) | No `NOT NULL` on name/phone |
| `APARTMENTS` | unnamed PK (`APART_ID`) | Area/rooms/price/address `NOT NULL` |
| `DEPARTMENTS` | unnamed PK (`DEPT_ID`) | `DEPT_NAME NOT NULL` |
| `EMPLOYEES` | unnamed PK (`EMP_ID`) | `FULL_NAME`, `POSITION NOT NULL`; `CHECK (education IN (...))`; `GENDER` default `'М'` |
| `CHILDREN` | unnamed PK (`CHILD_ID`) | `EMP_ID`, `CHILD_NAME NOT NULL` |
| `CUSTCOPY` | **none declared** | `CUST_NAME NOT NULL` only |

Unnamed PK/FK constraint names come from the APEX DDL export and were left unchanged.

### Oracle-compatible types

Observed types are Oracle-native: `CHAR`, `VARCHAR2`, `VARCHAR2(... CHAR)`, `NUMBER(p,s)`, `DATE`. View DDL uses `CREATE OR REPLACE FORCE EDITIONABLE VIEW` (Oracle 12c+ / APEX export style).

### Creation and insertion order

| Project | CREATE order | INSERT order | Dependency check |
|---|---|---|---|
| Warehouse | vendors → products → customers → orders → orderitems; FKs via `ALTER TABLE` after all creates | vendors → products → customers → orders → orderitems | Valid |
| Real estate | owners → apartments; FK after creates | owners → apartments | Valid |
| Human resources | departments → employees → children; FKs after creates | departments → employees → children | Valid |
| SQL Practice | `CUSTCOPY` only | `CUSTCOPY` rows | Independent snapshot |

Views correctly reference base tables that must already exist.

---

## 3. Data integrity

### Row inventory (48)

| Table | Rows |
|---|---:|
| `VENDORS` | 6 |
| `PRODUCTS` | 9 |
| `CUSTOMERS` | 5 |
| `ORDERS` | 2 |
| `ORDERITEMS` | 2 |
| `OWNERS` | 3 |
| `APARTMENTS` | 4 |
| `DEPARTMENTS` | 3 |
| `EMPLOYEES` | 5 |
| `CHILDREN` | 4 |
| `CUSTCOPY` | 5 |
| **Total** | **48** |

### Duplicate primary keys

Static parse of all `INSERT` scripts: **no duplicate logical primary keys** on any table, including logical `CUST_ID` uniqueness in `CUSTCOPY`.

### Foreign key integrity

All inserted child keys resolve to parent keys. No orphan rows detected.

### NOT NULL / CHECK

- No `NOT NULL` column is populated with `NULL` in the INSERT scripts.
- All `EMPLOYEES.EDUCATION` values are in `('высшее', 'среднее', 'начальное')`.
- There is no `CHECK` on `GENDER`; values present are `'М'` / `'Ж'` only.

### Dates and encoding

- Dates use ANSI Oracle literals: `DATE 'YYYY-MM-DD'`.
- Files with Cyrillic text (`03-human-resources/*`, warehouse academic queries) are **UTF-8**.
- Recovered HR department/education/position Cyrillic values are consistent with the `CHECK` constraint and academic queries.

### Missing order `20008` (documented, not fabricated)

Present orders: **`20005`**, **`20007`**.

`01-warehouse/05_academic_queries.sql` still contains the original lessons that filter `order_num = 20008` (detail listing, expanded price, `COUNT` / `SUM` examples). Against this snapshot those statements return **no detail rows**; aggregate `COUNT` is `0` and `SUM` is `NULL`. Original comments that describe non-empty `20008` results belong to an earlier dataset and are retained as academic history.

No order or order-item rows for `20008` were invented.

### Related snapshot quirks (not defects to “fix” by inventing data)

- Order dates are `2026-05-01` and `2026-01-30`; February-2026 date drills therefore return empty sets.
- `HAVING COUNT(*) >= 2` on orders and `HAVING COUNT(*) >= 3` on order items return empty sets with the current two single-customer / two-line-item snapshot shape.
- Department `30` (`Отдел маркетинга`) has no employees — matches the “departments without employees” exercise.
- `CUSTCOPY` email for `1000000005` is `NULL`, while `CUSTOMERS` has `customer05@example.com`. Treated as export-snapshot drift, not corrected.

---

## 4. SQL functionality review

Scripts reviewed for: `CREATE TABLE`, `ALTER TABLE`, `INSERT`, `SELECT`, `JOIN` (including Oracle comma-join form), `GROUP BY`, `HAVING`, aggregates, calculated fields, subqueries, `CREATE VIEW` / `CREATE OR REPLACE VIEW`.

### Findings

- No queries reference missing tables or missing columns relative to the packaged DDL.
- Warehouse academic script covers concatenation, `RTRIM` / `UPPER`, arithmetic calculated fields, `SOUNDEX`, date formatting, aggregates, `DISTINCT` aggregates, `GROUP BY` / `HAVING`.
- HR academic script covers joins, age calculation via `MONTHS_BETWEEN` / `SYSDATE`, `NOT IN` subqueries, grouping and view creation.
- Real-estate practice is limited to exported views plus count verification (no separate original query script was supplied).
- SQL Practice contains DDL + INSERT + count verification only.

### Sensitive information scan

| Category | Result |
|---|---|
| Credentials / passwords / wallet files | None found |
| Oracle APEX workspace IDs / account metadata | None found |
| Personal identification numbers | None found |
| Private phone numbers | Columns exist; stored values are `NULL` |
| Emails | Only `@example.com` placeholders (plus intentional `NULL`s) |
| Names / addresses | Synthetic / demo labels; textbook contact **Michelle Green** retained for `SOUNDEX` lesson |
| Environment mentions | Comment `Среда: oracleapex.com` is coursework context, not a secret |

No privacy redaction changes were required beyond the existing anonymization.

---

## 5. Execution testing

| Check | Result |
|---|---|
| Oracle Database available | No |
| SQL*Plus / SQLcl available | No |
| Scripts executed in isolated schema | **Not executed** |
| Destructive commands against an existing DB | Not run |

**Conclusion:** Validation is **static only**. Absence of runtime proof must not be read as Oracle incompatibility, and SQLite/PostgreSQL compatibility was not used as evidence.

---

## 6. Documentation review

| Item | Result |
|---|---|
| Root README section links | Valid (`01-warehouse/` … `04-sql-practice/`) |
| Per-section script names in READMEs | Valid; warehouse README previously omitted `06_original_schema_checks.sql` (fixed) |
| Execution order instructions | Present; clarified with required Oracle environment notes |
| Root `.gitignore` | Was missing; added |
| `QUALITY_AUDIT.md` | Created by this audit |

---

## 7. Confirmed defects and remaining limitations

### Fixed in this change set

1. Missing root `.gitignore`.
2. Incomplete Oracle environment documentation in the root README.
3. Warehouse README did not mention `06_original_schema_checks.sql`.
4. Missing audit report file (`QUALITY_AUDIT.md`).

### Confirmed limitations left unchanged (by design)

1. **Order `20008` absent** from `ORDERS` / `ORDERITEMS`; academic queries retained, results empty/`NULL`.
2. **`CUSTCOPY` has no primary key** in the APEX-exported DDL.
3. **Unnamed** primary/foreign key constraints on real-estate and HR tables (export form preserved).
4. **No runtime Oracle verification** in this environment.
5. **SYSDATE-dependent** HR age queries will change over time.
6. Some academic comments describe **historical** result sets, not this snapshot.
7. **CHAR** identifier columns (`CHAR(10)`, `CHAR(5)`, …) are space-padded in Oracle; equality predicates rely on Oracle `CHAR` blank-padded comparison semantics.
8. `CUSTCOPY` vs `CUSTOMERS` email difference for customer `1000000005`.
9. February-order and some `HAVING` examples intentionally yield empty results on this snapshot.

### Explicit non-actions

- No schema redesign.
- No invented assignments, orders or order items.
- No fabricated execution output.
- Original Russian comments and academic SQL left intact.

---

## 8. Required Oracle environment (summary)

See also the root `README.md`.

- Oracle Database **12c or later**, or Oracle APEX on Autonomous / `oracleapex.com`
- Empty / disposable schema (do **not** run CREATE/INSERT against a populated coursework schema)
- Client charset supporting UTF-8 Cyrillic (`NLS_LANG` / tool UTF-8 mode)
- Run each section’s numbered scripts in ascending order
- Warehouse academic checks: `05_academic_queries.sql`, then optionally `06_original_schema_checks.sql`
