# Project Overview — *Data Mining Tasks*

## 1. What is this project about?

This repository is the **complete coursework submission** for the *Data Mining* course offered by the **Information Systems department, Faculty of Computers and Information, Mansoura University** (Spring 2026). The course is taught jointly by:

- **Dr. Aya Nabil** — Excel + SQL (business-system / database track).
- **Eng. Taher Eladly** — Python (data-mining algorithms track).

The course brief asks the student to deliver an **end-to-end management system for a small product-based business** plus three **data-mining notebooks** that demonstrate the algorithms taught in lectures. Concretely, every deliverable in the lectures (slides 1‑7) and every assignment from the WhatsApp brief is implemented here, executed, and documented.

This single project therefore plays two roles simultaneously:

1. **An applied case study** — a fictitious electronics store ("the business") whose operations are tracked in Excel, then re-modelled as a relational database in SQL.
2. **A data-mining lab notebook** — three Jupyter notebooks that take public datasets and run the lecture's algorithms (Pandas pipelines, Apriori / FP-Growth, Decision Tree / KNN / Naive Bayes) over them.

## 2. The business domain (one consistent story across all 6 deliverables)

To make the project coherent, every deliverable describes the **same** small electronics shop:

```
                     ┌────────────────┐
                     │  Suppliers      │
                     │ (Apple Egypt,   │
                     │  Samsung, Dell, │
                     │  Logitech ME …) │
                     └───────┬─────────┘
                             │   Purchases
                             ▼
                     ┌────────────────┐         ┌─────────────┐
                     │   Product       │◄─────── │  Inventory  │
                     │ (Phones,        │   stock │   updates   │
                     │  Laptops,       │         └─────────────┘
                     │  Tablets,       │
                     │  Accessories)   │
                     └───────┬─────────┘
                             │   Sales
                             ▼
                     ┌────────────────┐
                     │   Customers     │
                     │ (Mansoura,      │
                     │  Cairo, Alex)   │
                     └────────────────┘
                             ▲
              Operating expenses (rent, salaries, utilities,
              marketing, repairs, cleaning, office)
                             ▲
                             └── feeds the Dashboard KPIs
```

There are exactly **5 business entities** mirrored across Excel and SQL:

| Entity | What it represents |
|---|---|
| **Product** | The catalogue — every SKU the shop can sell, with unit price and stock level. |
| **Sales** | One row per sale transaction. Each row links a `Product` to a `Customer`. |
| **Customers** | The customer database. `Total_Purchases` aggregates all their sales. |
| **Purchases** | Inbound supplier orders that replenish `Product` stock. |
| **Expenses** | Every overhead cost (rent, salaries, utilities, marketing, etc.). |

Every formula in the workbook, every CHECK in the SQL script, and every chart on the dashboard refers back to those five entities.

## 3. Architecture / data flow

```
                ┌──────────────────────────────────────────────┐
                │        BusinessSystem.xlsx (Excel)           │
                │                                               │
   user types ─►│  Product / Sales / Customers / Purchases     │──► live formulas re-compute
   numbers      │  / Expenses                                  │    Analysis, WhatIf, Pivots,
                │                                               │    Dashboard sheets
                └──────────────────────┬───────────────────────┘
                                       │  same data modelled relationally
                                       ▼
                ┌──────────────────────────────────────────────┐
                │        business_db.sql (MySQL Workbench)     │
                │                                               │
                │  CREATE DATABASE → 5 tables with PK/FK/CHECK │
                │  → INSERT sample rows                         │
                │  → 10 SELECT/JOIN/AGGREGATE queries           │
                └──────────────────────────────────────────────┘

                ┌──────────────────────────────────────────────┐
                │      Python data-mining notebooks            │
                │                                               │
                │  Iris / built-in transactions dataset         │
                │   ↓ Pandas (clean / filter / impute / plot)  │
                │   ↓ mlxtend (Apriori → FP-Growth → rules)    │
                │   ↓ scikit-learn (DT, KNN, NB) + metrics     │
                └──────────────────────────────────────────────┘
```

The **Excel workbook is the source of truth** for the business numbers; the **SQL script proves the same model can be normalised** into a relational schema; the **Python notebooks are independent labs** that teach the data-mining algorithms on canonical public datasets (so that each algorithm's behaviour can be compared with textbook reference values).

## 4. Implementation walk-through

Below is *exactly* how each deliverable is built — what's inside, why, and how the lecture's content maps to it.

### 4.1 Excel — `excel_business_system/BusinessSystem.xlsx`

> Solves **Tasks 1 & 2** of Dr. Aya's track.

10 sheets, **all formulas live** (no hard-coded numbers in computed columns):

| Sheet | Role | Key formulas |
|------|------|-------------|
| **Product** | Catalogue (10 SKUs) | `Stock_Value = D*E`, `Stock_Status = IF(E<10,"Reorder","Sufficient")` |
| **Sales** | 20 sale transactions | `Total_Sale = D*E`, `Category = VLOOKUP(B, Product, 3)`, `Customer_City = INDEX(Customers!C, MATCH(C, Customers!A, 0))`, `Unit_Cost = AVERAGEIF(Purchases…)`, `Profit = F-(D*M)`, `Margin = N/F` |
| **Customers** | 6 customers | `Total_Purchases = SUMIF(Sales!C, A, Sales!F)`, `Loyalty = IF(E>10000,"Loyal","Regular")`, `Rank = RANK(E, $E$2:$E$10, 0)` |
| **Purchases** | 12 supplier orders | `Total_Cost = D*E`, `Order_Type = IF(F>10000,"Bulk","Normal")`, `Category = VLOOKUP(C, Product, 3)` |
| **Expenses** | 15 monthly costs | `Flag = IF(C>2000,"Check","OK")`, `After_Cut_10pct = IF(G="No", C*0.9, C)` |
| **Analysis** | Supplier summary, remaining stock per product, **Top-5 customers via INDEX/MATCH on RANK** | `=SUMIF(Purchases!B, "Apple Egypt", Purchases!F)`, `=AVERAGEIF(...)` |
| **WhatIf** | 5 scenario tables | `Stock × 0.8`, `+5/+10/+15 % unit price`, `+3 customers in Cairo`, `Apple Egypt cost +10 %`, `cut 10 % non-essentials` |
| **GoalSeek** | Step-by-step instructions for 5 manual Goal Seek runs (Loyal threshold, profit target 1500, ≤ 50 000 purchase, ≤ 70 000 expenses, Stock_Value = 60 000 without changing qty) | n/a (UI workflow) |
| **Pivots** | SUMIFS / SUMPRODUCT equivalents of the required PivotTables + 3 charts (column / pie / line) | `=SUMIFS(Sales!F, Sales!I, "Phones")`, `=SUMPRODUCT((MONTH(Sales!G)=m)*(Sales!B=pid)*Sales!F)` |
| **Dashboard** | 6 KPI cards (Total Revenue, Total Profit, Avg Profit Margin, Total Expenses, Total Stock Value, Total Remaining Stock) + 3 charts | All KPIs via `SUM` / `SUMPRODUCT` |

Why these design choices?

- **Cross-sheet lookups via `VLOOKUP` + `INDEX/MATCH`** demonstrate both the older (VLOOKUP) and the more flexible (INDEX/MATCH) lookup patterns the lecture explicitly asked for.
- **Conditional formatting** on `Stock_Status`, `Loyalty`, and `Flag` columns highlights anomalies visually so the dashboard reader spots problems instantly.
- **What-If scenarios** are implemented with formula-driven copies of the source columns rather than Excel's *Scenario Manager*, because formula sheets re-calculate live as you edit input cells (a smoother demo for the dashboard).
- **Goal Seek** can only be invoked through Excel's UI; therefore the `GoalSeek` sheet documents the exact "Set cell / To value / By changing cell" mapping and the student must run each scenario manually and screenshot the dialog.

### 4.2 SQL — `sql_database/business_db.sql`

> Solves **Task 3** of Dr. Aya's track.

The same business is modelled as a **third-normal-form relational schema**:

```
Product (Product_ID PK, Product_Name, Category, Unit_Price ≥0, Stock_Quantity ≥0)
   ↑                            ↑
   │ FK                         │ FK
   │                            │
Sales (Sale_ID PK,              Purchases (Purchase_ID PK,
       Product_ID FK,                       Supplier_Name,
       Customer_ID FK,                      Product_ID FK,
       Quantity ≥0,                         Quantity ≥0,
       Unit_Price ≥0,                       Unit_Cost ≥0,
       Total_Sale ≥0,                       Total_Cost ≥0,
       Sale_Date)                           Purchase_Date)
   │
   │ FK
   ▼
Customers (Customer_ID PK, Customer_Name, City,
           Contact_Number, Total_Purchases default 0)

Expenses (Expense_ID PK, Expense_Type, Amount ≥0, Date, Notes)
```

Implementation choices:

- Every numeric column has a **`CHECK ≥ 0`** constraint so that `Total_Sale = -100` is rejected at the database level — defensive programming, not just a UI rule.
- **Foreign keys** are declared inline (in `CREATE TABLE`) *and* re-declared as commented-out `ALTER TABLE` statements at the bottom, because the lecture explicitly listed both forms as required.
- The script is **idempotent**: it begins with `DROP DATABASE IF EXISTS`, so re-running it always starts from a clean state.
- A bonus **correlated UPDATE** at the end re-syncs `Customers.Total_Purchases` from the `Sales` table so the column is consistent with the truth source.

The 10 required SELECT queries (low-stock products, sales by date, customers by city, expenses > 2000, three JOINs, stock value, total revenue, total expenses) are all included.

### 4.3 Python notebook — `section1_python_basics/section1_basics.ipynb`

> Section 1 fundamentals + the 3 lecture assignments.

Three short functions:

1. **`assignment_1(name, dept, degree)`** — bucket a numeric degree into one of five categorical grades (`Excellent / Very Good / Good / Pass / Fail`).
2. **`bmi_status(name, weight, height_cm)`** — converts cm to m, computes BMI = `kg / m²`, then buckets into `UNDERWEIGHT / NORMAL WEIGHT / OVERWEIGHT / OBESE`.
3. **DataFrame quick exercises** on the small 5×3 table from the slide deck (`df.shape[0]`, `df.sample`, `df.sort_values`, `df.query`, `df.tail`).

The notebook's purpose is to prove the student understands the language constructs (variables, conditions, loops, functions, pandas selection) **before** moving on to the algorithm-heavy sections.

### 4.4 Pandas pipeline — `task_pandas/task_pandas.ipynb`

> Solves **PY-A** ("apply every Pandas function from Section 3 on a real dataset").

Pipeline structure:

```
load_iris() ──► save to CSV ──► reload via pd.read_csv  (proves the I/O loop)
                                          │
                                          ├── shape / dtypes / info / describe / columns
                                          ├── head / tail / sample(n) / sample(frac)
                                          ├── loc / iloc selectors
                                          ├── drop rows / drop columns
                                          ├── query / sort_values / rename
                                          ├── astype('category')
                                          ├── hist() / boxplot()
                                          │
                                          ▼
                          inject ~10 % random NaNs ──► ALL fill strategies:
                                          ├── isnull / dropna(how='any') / dropna(how='all')
                                          ├── fillna(0)         (constant)
                                          ├── fillna({col: val}) (per-column)
                                          ├── ffill() / bfill()  (modern API)
                                          ├── fillna(method='ffill') in try/except (legacy slide syntax)
                                          ├── fillna(df.mean()) / fillna(df.median())
                                          └── fillna(df.mode().iloc[0])
                                          │
                                          ▼
                                  to_csv('iris_cleaned.csv')
```

Why Iris? It's small, ships with `scikit-learn` (no Kaggle download required), and behaves identically to a typical Kaggle tabular dataset. A one-line swap (`pd.read_csv('your_kaggle.csv')`) lets the notebook run on any Kaggle CSV the TA might prefer.

### 4.5 Frequent itemsets — `task_apriori_fpgrowth/task_apriori.ipynb`

> Solves **PY-B** (Apriori + FP-Growth + Association Rules).

Algorithmic flow:

```
transactions = list of baskets, e.g. [['Milk','Onion','Eggs'], ...]
        │
        ▼
TransactionEncoder() ─► one-hot encoded DataFrame (rows = baskets, cols = items)
        │
        ├── apriori(df, min_support=0.3, use_colnames=True)
        │       └── frequent itemsets table: itemsets / support
        │
        ├── fpgrowth(df, min_support=0.3, use_colnames=True)
        │       └── same frequent itemsets, computed via FP-tree (no candidate generation)
        │
        ├── set-equality assertion: Apriori output == FP-Growth output  ✓
        │
        ▼
association_rules(freq_ap, metric='confidence', min_threshold=0.7)
        └── rules table: antecedents / consequents / support / confidence / lift / leverage / conviction
                │
                ▼
filter(antecedent_len ≥ 1, confidence > 0.75, lift > 1.0)
        └── top-k rules sorted by lift
```

Three things this notebook is designed to prove:

1. **Apriori = FP-Growth (in output)** — the two algorithms must return the same set of frequent itemsets given the same `min_support`. The notebook asserts this with set equality.
2. **Filtering tricks from the lecture** — `length` column, `frozenset` lookup, multi-criterion filtering on confidence + lift.
3. **Interpretation** — the bottom markdown cell translates the top-lift rules into plain business English ("buying Onion strongly predicts buying Eggs").

### 4.6 Classification — `task_classification/task_classification.ipynb`

> Solves **PY-C** (Decision Tree + KNN + Naive Bayes + Confusion Matrix).

Workflow:

```
load_iris (built-in) ─► clean & encode (template ready for Kaggle CSVs)
        │
        ▼
train_test_split(test_size=0.30, stratify=y, random_state=42)
        │
        ├── X_tr, X_te                — used by Decision Tree and Naive Bayes (no scaling needed)
        ├── X_tr_s, X_te_s            — StandardScaler applied (used by KNN)
        │
        ▼
3 models trained side-by-side:
    Decision Tree (criterion='entropy', random_state=42)
    KNN          (n_neighbors=5, on scaled features)
    Naive Bayes  (GaussianNB)
        │
        ▼
For each model:
    confusion_matrix      → labelled DataFrame
    classification_report → precision / recall / F1 / support per class
    ConfusionMatrixDisplay → matplotlib heat-map figure
        │
        ▼
results_df → bar chart of (accuracy, precision, recall, F1) per model
        │
        ▼
plot_tree(decision_tree)  → visual tree of split decisions
        │
        ▼
Bonus: hand-solved confusion-matrix from knn+naive+bayes+confusion.pdf
       (TP=3, TN=4, FP=2, FN=1 → Acc=0.70, Recall=0.75, Precision=0.60, F1=0.667)
       verified with sklearn.confusion_matrix().
```

Implementation rationale:

- **Iris** is the canonical lecture dataset and reaches ≥ 0.93 accuracy with all three models, so the comparison shows differences without noise from a hard dataset.
- **`stratify=y`** keeps class ratios identical between train and test — important for fair confusion-matrix comparison on small datasets.
- **`StandardScaler`** is applied only to KNN because Euclidean distance is scale-sensitive (the slides specifically warn about this); Decision Tree and Naive Bayes are scale-invariant so we feed them unscaled features.
- The **`average='binary' if y.nunique()==2 else 'macro'`** trick means the same code works on Iris (3-class) and on any binary Kaggle dataset the student swaps in.

## 5. Concepts demonstrated (mapping to the lecture syllabus)

| Lecture topic | Where to find it |
|---|---|
| Python fundamentals (variables, control flow, functions) | `section1_basics.ipynb` |
| Pandas Series / DataFrame creation, I/O | `task_pandas.ipynb` cells 1-2 |
| `loc` / `iloc` / `drop` / `describe` | `task_pandas.ipynb` cells 3-5 |
| `query` / `sort_values` / `rename` / `astype('category')` | `task_pandas.ipynb` cells 5-6 |
| Histogram & boxplot | `task_pandas.ipynb` cell 7 |
| Missing-value handling (every strategy from the lecture) | `task_pandas.ipynb` cells 8.1-8.4 |
| Frequent itemsets (support, confidence, lift) | `task_apriori.ipynb` markdown cells 1, 6 |
| Apriori algorithm | `task_apriori.ipynb` cell 4 |
| FP-Growth algorithm | `task_apriori.ipynb` cell 5 |
| Association rules + filtering | `task_apriori.ipynb` cells 6-7 |
| Classification fundamentals | `task_classification.ipynb` cells 1-2 |
| Decision Tree + entropy + Information Gain | `task_classification.ipynb` cells 4, 6 |
| K-Nearest Neighbors + distance metrics + scaling | `task_classification.ipynb` cells 3-4 |
| Naive Bayes + Bayes theorem | `task_classification.ipynb` cell 4 |
| Confusion matrix + accuracy/precision/recall/F1 | `task_classification.ipynb` cells 4, 7 |
| Hand-solved confusion-matrix exercise | `task_classification.ipynb` cell 7 |
| Relational design (PK / FK / CHECK) | `business_db.sql` lines 18-78 |
| SELECT / WHERE / BETWEEN / GROUP BY / JOIN / aggregate | `business_db.sql` lines 110-170 |
| Excel formulas (SUM/AVERAGE/IF/SUMIF/COUNTIF) | `BusinessSystem.xlsx → Product / Sales / Customers / Purchases / Expenses` |
| VLOOKUP / INDEX-MATCH / RANK | `BusinessSystem.xlsx → Sales / Customers / Analysis` |
| What-If scenarios + Goal Seek | `BusinessSystem.xlsx → WhatIf / GoalSeek` |
| Pivot Tables + Pivot Charts + Dashboard | `BusinessSystem.xlsx → Pivots / Dashboard` |

## 6. Tools & libraries used

| Tool | Version tested | Purpose |
|---|---|---|
| Microsoft Excel | 2016+ | T1, T2 |
| MySQL Workbench | 8.x | T3 |
| Anaconda Distribution | Python 3.11 | Notebook runtime |
| Pandas | 3.0 (also tested on 1.5 / 2.x) | Data wrangling |
| NumPy | 2.x | Numerics |
| Matplotlib | 3.10 | Plots |
| scikit-learn | 1.8 | Decision Tree, KNN, Naive Bayes, metrics |
| mlxtend | 0.24 | Apriori, FP-Growth, association rules |
| openpyxl | 3.x | (used to *generate* the Excel workbook in CI; not required at runtime) |

## 7. How the deliverables were produced (build process)

> This is purely informational — useful if you want to regenerate any deliverable from scratch.

- The **Excel workbook** was authored programmatically with `openpyxl` so every formula, conditional-format rule, and chart is reproducible from a script (`build_xlsx.py` in the original build directory). On first open, Excel re-evaluates every formula.
- The **SQL script** is hand-written and verified against MySQL 8 syntax (it also runs on MariaDB 10).
- The **Jupyter notebooks** were authored with `nbformat`, then **executed end-to-end with `jupyter nbconvert --execute`** before commit. That's why outputs, dataframes, and plots appear inline when you open them on GitHub — no kernel needed for grading.
- Pre-execution allowed me to catch a real-world API drift: pandas 3.x removed the `method=` keyword from `fillna()`. The Pandas notebook now demonstrates **both** the modern (`.ffill()`) and legacy (`fillna(method='ffill')`) syntaxes wrapped in a `try / except`, so it runs identically on pandas 1.x, 2.x, and 3.x.

## 8. Limitations & open follow-ups

- The Excel file uses **SUMIFS-equivalents** for the Pivot summaries; real PivotTable / PivotChart objects can only be authored inside the Excel application. The `Pivots` sheet documents the exact field placements so the student can rebuild real Pivots in 30 seconds each.
- The **Goal Seek** runs are documented but not executed in the file (Goal Seek is a UI action that mutates the input cell — not a stored object). The `GoalSeek` sheet lists each scenario's *Set cell / To value / By changing cell* mapping and the student is expected to screenshot each dialog.
- The Python notebooks default to **Iris** because it ships with `scikit-learn` and reproduces well. Each notebook contains a one-line swap pattern for any Kaggle CSV the TA prefers. The Apriori notebook ships its own embedded transactions list so it runs without external data.
- Charts in the Excel dashboard are **static** at file open time. If you want them to filter interactively, drop a Slicer over the dashboard via `Insert → Slicer` (instructions in `excel_business_system/GUIDE.md`).

## 9. References

The lecture materials this project is built on:

- `Section+1_Data+Mining.pdf` — Python fundamentals & Pandas basics
- `Section+2_Data+Mining.pdf` — Importing data
- `Section+3_+Data+Mining.pdf` + `Section+3_Data+Mining_notebook.html` — Pandas manipulation
- `missing_values.html` — Handling NaN
- `Section+5_Data+Mining_Frequent-Itemset.pdf` + the Apriori/FP-Growth notebook
- `Section+6_Data+Mining_Classification.pdf` — Decision Trees
- `Section+7_+Classification_part+2.pdf` + `knn+naive+bayes+confusion.pdf` — KNN, Naive Bayes, Confusion Matrix
- WhatsApp brief from Dr. Aya & Eng. Taher — task statements, due dates

The full 40 KB walk-through that synthesises every slide and notebook into one document lives at [`docs/Data_Mining_Course_Full_Guide.md`](docs/Data_Mining_Course_Full_Guide.md).

---

**Author:** Omar Ammar · Information Systems, Mansoura · 2026
