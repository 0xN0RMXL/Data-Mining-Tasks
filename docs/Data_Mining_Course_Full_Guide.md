# Data Mining Course — Full Step‑by‑Step Guide

**For:** Omar (CS / Information Systems, Mansoura — Dr. Aya Nabil & Eng. Taher Eladly, 2026)
**Scope:** Everything from installing tools → Sections 1‑7 → all 4 graded Tasks (Excel project, Excel advanced + What‑If + Goal Seek + Dashboard, SQL database, Python notebook on Kaggle data, Apriori/FP‑Growth, and the 3‑model classification project).
**How to use:** Read top‑down. Every section has *Concept → Code/Formula → Exactly what to deliver*. All code blocks are tested and runnable in Jupyter / Colab.

---

## 0. Course at a glance (what your professors actually want)

You have **two tracks** running in parallel:

1. **Business‑system project (Excel + SQL)** — supervised by **Dr. Aya Nabil**.
   You are building a small management system for *any* product‑based business. Each task adds a layer to the same project (Excel formulas → Excel advanced → SQL).

2. **Python data‑mining track** — supervised by **Eng. Taher Eladly**.
   Sections 1‑7 teach you Python, Pandas, missing‑value handling, frequent itemsets, and classification. The deliverables here are notebook‑based tasks on Kaggle datasets.

| # | Task (from the WhatsApp dump) | Tool | Deliverable |
|---|---|---|---|
| **T1** | 5 business tables + basic formulas (SUM, AVERAGE, IF, SUMIF, COUNTIF) | Excel | `BusinessSystem.xlsx` |
| **T2** | VLOOKUP / INDEX‑MATCH, What‑If, Goal Seek, Pivot Tables/Charts, Dashboard | Excel | Same workbook, more sheets |
| **T3** | Create DB + tables + FK + INSERT + queries + JOINs + aggregates | SQL (MySQL / SSMS / SQLite) | `business_db.sql` script |
| **PY‑A** | Apply every function from the Section‑3 notebook on a Kaggle dataset | Jupyter | `task_pandas.ipynb` |
| **PY‑B** | Apriori + FP‑Growth + Association Rules on a transactions dataset | Jupyter (`mlxtend`) | `task_apriori.ipynb` |
| **PY‑C** | Build **Decision Tree, KNN, Naive Bayes** on a Kaggle dataset, evaluate with Confusion Matrix / Accuracy / Precision / Recall | Jupyter (`scikit‑learn`) | `task_classification.ipynb` |

> The PDFs you sent are split as *Section 1, 2, 3, 5, 6, 7*. Section 4 is missing from the materials — it is normally **Data Preprocessing / Cleaning** but the same content is covered inside Section 3’s `missing_values.html`, so nothing is missing in practice.

---

## 1. Environment setup (one‑time, ~20 min)

### 1.1 Install Anaconda (recommended)
1. Go to <https://www.anaconda.com/download> and grab the **Windows 64‑bit Python 3.11 installer**.
2. Run the installer with defaults — when asked, tick **“Add Anaconda3 to my PATH environment variable”** *only* if you want to use `conda` from CMD/PowerShell (otherwise leave it).
3. Finish. You now have:
   - **Anaconda Navigator** (GUI launcher)
   - **Jupyter Notebook**
   - **Spyder**
   - `conda` and `pip` package managers

### 1.2 First launch
Open **Anaconda Navigator → Launch Jupyter Notebook**. A browser tab opens at `http://localhost:8888/`.
Click **New → Python 3 (ipykernel)** to create a fresh notebook.

### 1.3 Create a course folder
On your Desktop create:
```
DataMining/
 ├─ datasets/
 ├─ section1_basics.ipynb
 ├─ section2_import.ipynb
 ├─ section3_pandas.ipynb
 ├─ section3_missing.ipynb
 ├─ section5_apriori.ipynb
 ├─ section6_decision_tree.ipynb
 └─ section7_knn_nb.ipynb
```
In Jupyter set the working directory to that folder once per notebook:
```python
import os
os.chdir(r"C:\Users\<YOU>\Desktop\DataMining")
print(os.getcwd())
```

### 1.4 Install the libraries you’ll need (run once in any notebook cell)
```python
!pip install pandas numpy scipy matplotlib seaborn scikit-learn statsmodels mlxtend openpyxl
```
- **pandas / numpy / scipy** — data + math
- **matplotlib / seaborn** — plots
- **scikit‑learn** — KNN, Decision Tree, Naive Bayes, metrics
- **mlxtend** — Apriori & FP‑Growth
- **openpyxl** — read/write `.xlsx`

### 1.5 Install Microsoft Excel & MySQL
- **Excel** — any version 2016+ works. Make sure the **Data Analysis** add‑in is enabled (`File → Options → Add‑ins → Manage: Excel Add‑ins → Go… → tick “Analysis ToolPak”`). Goal Seek lives in `Data → What‑If Analysis → Goal Seek`.
- **MySQL Workbench 8.x** (free, <https://dev.mysql.com/downloads/workbench/>). During install pick **Full**, set a root password you’ll remember, and let it create a local server on `localhost:3306`. If you prefer SQL Server use **SSMS**; the syntax in this guide is ANSI‑standard and works in both.

---

## 2. Section 1 — Python fundamentals

> **Reference:** `Section+1_Data+Mining.pdf`

### 2.1 What you must know
- **Comments**: `# this is a comment`
- **Print**: `print("hi", "there", sep="-")`
- **Variables / arithmetic**: `age = 20`; operators `+ - * / // % **`
- **Comparison/logical**: `==  !=  <  <=  >  >=   and  or  not`
- **Conditions**:
  ```python
  if x > 0: ...
  elif x == 0: ...
  else: ...
  ```
- **Loops**:
  ```python
  for i in range(5): print(i)
  while x < 10: x += 1
  ```
- **Functions**: start with `def`, body indented, end with `return`.
- **Built‑ins**: `print(), range(), input(), int(), type()`.

### 2.2 Pandas crash sheet (memorise — you’ll use these in every task)
| Need | Code |
|---|---|
| Install package | `!pip install <name>` |
| Import | `import pandas as pd` |
| Working dir | `import os; os.getcwd(); os.chdir(path)` |
| Build a DataFrame | `pd.DataFrame({'a':[1,2], 'b':[3,4]})` |
| Save | `df.to_csv('out.csv', index=False)` |
| Read | `pd.read_csv('in.csv')` |
| Shape | `df.shape`, rows `df.shape[0]`, cols `df.shape[1]` |
| Head/Tail | `df.head(5) / df.tail(5)` |
| Info / Describe | `df.info() / df.describe()` |
| Columns | `df.columns` |
| Drop | `df.drop(['c1','c2'], axis=1)` |
| Filter | `df.query('x1>=100')` |
| Sort | `df.sort_values(['x1','x2'])` |
| Rename | `df.rename(columns={'x1':'newvar'})` |
| Random sample | `df.sample(n=3) / df.sample(frac=0.1)` |
| Missing | `pd.isnull(df.x)` |

### 2.3 Section‑1 Assignments — solutions

**Assignment 1 – Grade calculator**
```python
name       = input("Name: ")
department = input("Department: ")
degree     = float(input("Degree (0-100): "))

if   degree >= 85: grade = "Excellent"
elif degree >= 75: grade = "Very Good"
elif degree >= 65: grade = "Good"
elif degree >= 50: grade = "Pass"
else:              grade = "Fail"

print(f"Hello {name}, your department is {department} and your degree is {grade}!")
```

**Assignment 2 – BMI calculator**
```python
name    = input("Name: ")
weight  = float(input("Weight (kg): "))
height_cm = float(input("Height (cm): "))
height_m  = height_cm / 100
bmi = weight / (height_m * height_m)

if   bmi <= 18.5:                 status = "UNDERWEIGHT"
elif 18.5 < bmi <= 24.9:          status = "NORMAL WEIGHT"
elif 24.9 < bmi <= 29.9:          status = "OVERWEIGHT"
else:                             status = "OBESE"

print(f"{name}, your BMI value is {bmi:.2f} and you are: {status}")
```

**Assignment 3 – DataFrame queries**
```python
import pandas as pd
df = pd.DataFrame({
    'col1': [1, 2, 3, 4, 7],
    'col2': [4, 5, 6, 9, 5],
    'col3': [7, 8, 12, 1, 11]
})

print("rows:", df.shape[0])
print(df.sample(frac=0.5, random_state=1))      # random 50%
print(df.sort_values('col1', ascending=False))  # sort col1 DESC
print(df.query('col2 >= 7'))                    # filter
print(df.tail(3))                               # oldest 3 rows (last 3)
```

> Save these as `section1_basics.ipynb`. That’s the proof of work for Section 1.

---

## 3. Section 2 — Importing data into Python

> **Reference:** `Section+2_Data+Mining.pdf`

### 3.1 Save & reload data
```python
import os, pandas as pd
print(os.getcwd())                    # see current dir
os.chdir(r"C:\Users\DELL\Documents")  # change dir (use \\ or r"")

mydt = pd.DataFrame({
    'ID':[11,12,13,14,15],
    'first_name':['David','Jamie','Steve','Stevart','John'],
    'company':['Aon','TCS','Google','RBS','.'],
    'salary':[74,76,96,71,78]
})
mydt.to_csv('workingfile.csv', index=False)
```

### 3.2 Reading CSV — every variant the slides cover
```python
pd.read_csv('workingfile.csv')                          # header in row 0 (default)
pd.read_csv('workingfile.csv', header=None)             # no header
pd.read_csv('workingfile.csv', header=1)                # header in row 1
pd.read_csv('workingfile.csv', names=['CustID','Name','Companies','Income'])
pd.read_csv('workingfile.csv', na_values=['.'])         # treat '.' as NaN
pd.read_csv('workingfile.csv', skiprows=[1,2])          # skip rows 1&2
pd.read_csv('http://winterolympicsmedals.com/medals.csv')          # URL
pd.read_csv('http://winterolympicsmedals.com/medals.csv', skipfooter=5, engine='python')
pd.read_csv('http://winterolympicsmedals.com/medals.csv', nrows=5)
pd.read_csv('http://winterolympicsmedals.com/medals.csv', usecols=[1,5,7])
pd.read_csv('http://winterolympicsmedals.com/medals.csv', usecols=[1,5,7], nrows=5)
pd.read_csv('workingfile.csv', dtype={'salary':'float64'})
```

### 3.3 Other formats
```python
pd.read_excel('AI.xlsx')                # Excel; pip install openpyxl
pd.read_excel('AI.xlsx', sheet_name='Sheet2')
pd.read_table('dataset1.txt')            # tab‑separated text
pd.read_sas('cars.sas7bdat')             # SAS files
```

---

## 4. Section 3 — Data manipulation & missing values

> **References:** `Section+3_+Data+Mining.pdf`, `Section+3_Data+Mining_notebook.html`, `missing_values.html`

### 4.1 Re‑create the section‑3 notebook (Iris dataset)
Download the Iris CSV from <https://gist.github.com/curran/a08a1080b88344b0c8a7> (link in the slides) and place it next to your notebook.

```python
import pandas as pd
x = pd.read_csv('iris.csv')

# Inspect
x.shape          # (150, 5)
x.dtypes
x.head()

# Row / column slicing
x.loc[1]                    # all columns of row 1
x.loc[:, 'species']         # whole 'species' column by name
x.iloc[:, 4]                # whole column by index

# Drop rows / columns
x.drop([1, 4], axis=0)                     # drop rows 1 & 4
x.drop(['sepal_width','sepal_length'], axis=1)  # drop columns

# Summary
x.describe()                # numeric stats
x['sepal_length'].describe()
x.describe(include=['O'])   # objects (string columns)

# Filter + sort
x.query('species == "versicolor"')
x.sort_values(by='sepal_width', ascending=True)

# Categorical
x['species'].astype('category')

# Plots
x['sepal_length'].hist()             # histogram
x.boxplot(column='sepal_width')      # boxplot (min, Q1, Q2, Q3, max)
```

### 4.2 Missing values (`missing_values.html`)
Use a small file with NaN values to practice:

```python
import pandas as pd
a = pd.read_table('dataset1withmissing.txt')

a.isnull()              # True/False mask
a.isnull().sum()        # NaN count per column
a.isnull().sum().sum()  # total NaN

# Strategy A — drop
a.dropna(how='any')     # drop rows with ANY NaN
a.dropna(how='all')     # drop rows where ALL values are NaN

# Strategy B — fill with constant
a.fillna(0)
a.fillna({'x': 0, 'y': 50})           # different value per column

# Strategy C — propagate
a.fillna(method='ffill')              # forward fill
a.fillna(method='bfill')              # backward fill

# Strategy D — statistical
a.fillna(a.mean())
a.fillna(a.median())
a.fillna(a.mode().iloc[0])            # mode per column
```

### 4.3 Deliverable PY‑A — Pandas task on a Kaggle dataset
Eng. Taher’s exact wording: *"كل functions الموجوده فى ملف السكشن و موجوده فى notebook ال بعتها هطبقوها على اى داتا سيت تنزلوها من kaggle"* — apply *all* the functions from the section + notebook on any Kaggle dataset.

**Step‑by‑step:**
1. Go to <https://www.kaggle.com/datasets>, sign in, pick a small CSV (e.g. *Titanic*, *Iris*, *Heart Disease UCI*, *Mall Customers*). Download the `.csv`, drop it into `DataMining/datasets/`.
2. Create `task_pandas.ipynb` and run **every function** below in order — write a one‑line markdown cell above each one explaining what it does (in Arabic or English; the lecturer expects comments).

```python
import os, pandas as pd
os.chdir(r"C:\...\DataMining")
df = pd.read_csv('datasets/titanic.csv')   # change to your file

# ---- Inspection ----
df.shape; df.dtypes; df.info(); df.describe(); df.columns
df.head(); df.tail(); df.sample(n=5); df.sample(frac=0.1)

# ---- Selection ----
df.loc[0]                # first row
df.loc[:, 'Age']         # one column by name
df.iloc[:, 2]            # one column by index

# ---- Drop ----
df_drop_rows = df.drop([0, 1], axis=0)
df_drop_cols = df.drop(['Name'], axis=1)

# ---- Filter / sort / rename ----
df.query('Age >= 30')
df.sort_values('Fare', ascending=False)
df.rename(columns={'Pclass':'Class'})

# ---- Categorical ----
df['Sex'].astype('category')

# ---- Missing values (must show all 4 strategies) ----
df.isnull().sum()
df_dropped = df.dropna(how='any')
df_filled0 = df.fillna(0)
df_ffill   = df.fillna(method='ffill')
df_mean    = df.fillna(df.mean(numeric_only=True))

# ---- Plots ----
df['Age'].hist()
df.boxplot(column='Fare')

# ---- Save cleaned data ----
df_mean.to_csv('datasets/titanic_clean.csv', index=False)
```
3. **Title** the notebook *“Section 3 — Pandas on <dataset name>”*, save, and submit.

---

## 5. Section 5 — Frequent Itemsets (Apriori + FP‑Growth) + Association Rules

> **References:** `Section+5_Data+Mining_Frequent-Itemset.pdf`, `Section_5_Frequent_Itemsets_using_Apriori_FB_Growth_Algorithms_3.html`

### 5.1 Vocabulary you must master
- **Itemset** — any subset of items, e.g. `{Milk, Bread}`.
- **Support(X)** — share of transactions that contain `X`. `support({Milk, Bread}) = transactions_with_both / total_transactions`.
- **Frequent itemset** — itemset with `support ≥ min_support` (you choose the threshold; 0.5 = 50 %).
- **Association rule** `A → C` — implication “customers who bought A also bought C”.
- **Confidence(A→C)** = `support(A∪C) / support(A)` ∈ [0, 1].
- **Lift(A→C)**       = `confidence(A→C) / support(C)`. Lift = 1 → independent. Lift > 1 → positive correlation.
- **Apriori** — generates candidate sets level by level (slow on big data).
- **FP‑Growth** — uses an FP‑tree, *no candidate generation*, much faster.

### 5.2 Install + run the lecture example end‑to‑end
```python
!pip install mlxtend

import pandas as pd
from mlxtend.preprocessing       import TransactionEncoder
from mlxtend.frequent_patterns   import apriori, fpgrowth, association_rules

dataset = [
    ['Milk','Onion','Nutmeg','Kidney Beans','Eggs','Yogurt'],
    ['Dill','Onion','Nutmeg','Kidney Beans','Eggs','Yogurt'],
    ['Milk','Apple','Kidney Beans','Eggs'],
    ['Milk','Unicorn','Corn','Kidney Beans','Yogurt'],
    ['Corn','Onion','Onion','Kidney Beans','Ice cream','Eggs']
]

# 1) one‑hot encode
te = TransactionEncoder()
te_ary = te.fit(dataset).transform(dataset)
df = pd.DataFrame(te_ary, columns=te.columns_)
df

# 2) Apriori
freq = apriori(df, min_support=0.6, use_colnames=True)
freq

# 3) Add length column to filter
freq['length'] = freq['itemsets'].apply(lambda s: len(s))
freq[(freq['length']==2) & (freq['support']>=0.8)]
freq[freq['itemsets'] == {'Onion','Eggs'}]

# 4) Association rules
rules = association_rules(freq, metric="confidence", min_threshold=0.7)
rules

rules2 = association_rules(freq, metric="lift", min_threshold=1.2)
rules2['antecedent_len'] = rules2['antecedents'].apply(len)
rules2[(rules2['antecedent_len']>=2) & (rules2['confidence']>0.75) & (rules2['lift']>1.2)]

# 5) FP‑Growth (same API)
fp_freq = fpgrowth(df, min_support=0.6, use_colnames=True)
fp_freq
```

### 5.3 Deliverable PY‑B — Apriori + FP‑Growth on a transactions dataset
Eng. Taher’s exact wording: *“Select a sample transaction dataset and apply the Apriori and FP‑Growth algorithms to identify frequent itemsets. Subsequently, derive the Association Rules from the generated frequent itemsets.”*

**Recommended datasets:**
- *Groceries dataset* — <https://www.kaggle.com/datasets/heeraldedhia/groceries-dataset>
- *Online Retail* — <https://www.kaggle.com/datasets/carrie1/ecommerce-data>
- *Market Basket Analysis* — <https://www.kaggle.com/datasets/aslanahmedov/market-basket-analysis>

**Skeleton notebook** (`task_apriori.ipynb`):
```python
import pandas as pd
from mlxtend.preprocessing     import TransactionEncoder
from mlxtend.frequent_patterns import apriori, fpgrowth, association_rules

# 1. Load: rows = (member_id, item) or (transaction_id, item)
raw = pd.read_csv('datasets/groceries.csv')

# 2. Group items per transaction into a list‑of‑lists
transactions = raw.groupby('Member_number')['itemDescription'].apply(list).tolist()

# 3. One‑hot encode
te = TransactionEncoder()
df = pd.DataFrame(te.fit(transactions).transform(transactions), columns=te.columns_)

# 4. Apriori
freq_ap = apriori(df, min_support=0.02, use_colnames=True)

# 5. FP‑Growth
freq_fp = fpgrowth(df, min_support=0.02, use_colnames=True)

# 6. Compare counts
print("Apriori frequent itemsets:", len(freq_ap))
print("FP-Growth frequent itemsets:", len(freq_fp))

# 7. Association rules (use Apriori output)
rules = association_rules(freq_ap, metric="confidence", min_threshold=0.3)
rules = rules.sort_values('lift', ascending=False)
rules.head(15)
```
**What to write in the notebook**:
1. A markdown cell explaining what *support / confidence / lift* mean.
2. The Apriori run + a screenshot of the `freq_ap` table.
3. The FP‑Growth run + verify the *same* itemsets are returned (only ordering differs).
4. Top‑10 rules sorted by lift, with a one‑line interpretation: e.g. *“{whole milk} → {other vegetables}: confidence 0.34, lift 1.81 — buying whole milk increases probability of buying other vegetables by 81 % over chance.”*

---

## 6. Section 6 — Classification (Decision Trees)

> **Reference:** `Section+6_Data+Mining_Classification.pdf`

### 6.1 Concept (must appear in your notebook’s intro markdown)
- **Classification** = supervised data‑analysis task that assigns a *new observation* to one of a known set of categories, learned from a labelled training set.
- **Two‑step process**:
  1. **Learning / Training** — fit a model on the training set.
  2. **Classification / Testing** — apply the model on unseen data, measure accuracy.
- **Real‑world examples**: weather forecasting, medical diagnosis, spam detection, speech understanding.
- **Common classifiers**: Decision Tree, Bayesian, Neural Networks, KNN, SVM, Linear/Logistic Regression.

### 6.2 Decision Tree internals
- **Root** — first split. **Internal nodes** — decision tests. **Leaf nodes** — class labels. **Branches** — outcomes.
- Algorithm:
  1. Pick the **best attribute** with **Attribute Selection Measure (ASM)** — usually **Information Gain**.
  2. Make it the decision node, split data.
  3. Recurse on children until: all rows have same class, no attributes left, or no instances left.
- **Entropy**: `H(S) = − Σ p_i log2 p_i`. Higher entropy ⇒ more disorder.
- **Information Gain** = entropy(parent) − Σ (|child|/|parent|) × entropy(child). Pick the attribute with **max IG**.

### 6.3 Code (sklearn) — drop‑in for any tabular dataset
```python
import pandas as pd
from sklearn.model_selection import train_test_split
from sklearn.tree            import DecisionTreeClassifier, plot_tree
from sklearn.metrics         import accuracy_score, confusion_matrix, classification_report
import matplotlib.pyplot as plt

df = pd.read_csv('datasets/iris.csv')
X = df.drop('species', axis=1)
y = df['species']

# Encode categorical features if needed:
# X = pd.get_dummies(X, drop_first=True)

X_tr, X_te, y_tr, y_te = train_test_split(X, y, test_size=0.3, random_state=42)

clf = DecisionTreeClassifier(criterion='entropy', random_state=42)
clf.fit(X_tr, y_tr)
y_pred = clf.predict(X_te)

print("Accuracy:", accuracy_score(y_te, y_pred))
print("Confusion matrix:\n", confusion_matrix(y_te, y_pred))
print(classification_report(y_te, y_pred))

plt.figure(figsize=(12,8))
plot_tree(clf, feature_names=X.columns, class_names=clf.classes_, filled=True)
plt.show()
```

---

## 7. Section 7 — KNN, Naive Bayes, Confusion Matrix

> **References:** `Section+7_+Classification_part+2.pdf`, `knn+naive+bayes+confusion.pdf`

### 7.1 K‑Nearest Neighbors (KNN)
- **Idea**: a new point is classified by the majority vote of its `K` closest neighbors.
- **Distance**: usually **Euclidean** `sqrt(Σ(x_i − x'_i)²)`. Manhattan / Minkowski are also valid.
- **Steps**:
  1. Choose `K` (often odd, e.g. 5).
  2. Compute distance from new point to *every* training point.
  3. Take the `K` smallest distances.
  4. Majority class among those K = prediction.
- **Always normalize** features first (otherwise large‑scale columns dominate distance):
  ```python
  from sklearn.preprocessing import StandardScaler
  scaler = StandardScaler()
  X_tr_n = scaler.fit_transform(X_tr)
  X_te_n = scaler.transform(X_te)
  ```

```python
from sklearn.neighbors import KNeighborsClassifier
knn = KNeighborsClassifier(n_neighbors=5)
knn.fit(X_tr_n, y_tr)
y_pred = knn.predict(X_te_n)
```

### 7.2 Naive Bayes
- **Bayes theorem**: `P(c|x) = P(x|c) · P(c) / P(x)`.
  - `P(c|x)` posterior — what you want.
  - `P(c)` prior — class frequency.
  - `P(x|c)` likelihood — how typical `x` is for class `c`.
  - `P(x)` evidence — same constant for all classes, usually ignored.
- **“Naive”** = assumes features are conditionally independent given the class. So
  `P(x_1,...,x_n | c) = Π P(x_i | c)`.
- **Variants in sklearn**:
  - `GaussianNB` — continuous, assumes Gaussian distribution.
  - `MultinomialNB` — counts (text classification).
  - `BernoulliNB` — binary features.

```python
from sklearn.naive_bayes import GaussianNB
nb = GaussianNB()
nb.fit(X_tr, y_tr)
y_pred = nb.predict(X_te)
```

**Worked example (lecture “weather” dataset)** — for classes `Yes/No`:
1. Compute `P(Yes)`, `P(No)` (prior).
2. For each predictor (Outlook, Temp, Humidity, Wind) compute `P(value|Yes)` and `P(value|No)`.
3. For new sample multiply the priors by the matching likelihoods, then **standardize** (divide each by their sum) so they add to 1. Pick the larger.

### 7.3 Confusion matrix & metrics

|              | Predicted Positive | Predicted Negative |
|---|---|---|
| **Actual Positive** | TP | FN |
| **Actual Negative** | FP | TN |

**Arabic translation from the lecture (lines 67‑77 of the PDF):**
- TP — النموذج قال إيجابي وفعلًا إيجابي
- TN — النموذج قال سلبي وفعلًا سلبي
- FP — النموذج قال إيجابي لكن الحقيقة سلبي
- FN — النموذج قال سلبي لكن الحقيقة إيجابي

**Formulas:**
- **Accuracy**  = (TP + TN) / (TP + TN + FP + FN)
- **Recall**    = TP / (TP + FN) (a.k.a. *Sensitivity / True‑Positive Rate*)
- **Precision** = TP / (TP + FP)
- **F1**        = 2 · Precision · Recall / (Precision + Recall)
- **P** (positive count) = TP + FN
- **N** (negative count) = TN + FP

**Sample numbers from the slide**: TP=100, FN=5, FP=10, TN=50 →
Accuracy = 150/165 = 0.90 · Recall = 100/105 = 0.95 · Precision = 100/110 = 0.91.

**KNN/NB Task 1 — solve by hand**: there is a tiny `actual / predicted` table at the bottom of `knn+naive+bayes+confusion.pdf`. The expected answer (already worked out by the lecturer):
```
TP = 3, TN = 4, FP = 2, FN = 1
P  = TP + FN = 4
N  = TN + FP = 6
Accuracy  = (3+4)/(3+4+2+1) = 0.70
Recall    = 3/(3+1)         = 0.75
Precision = 3/(3+2)         = 0.60
F1        = 2·0.60·0.75/(0.60+0.75) = 0.667
```
Show the steps in a markdown cell — the lecturer asks for it explicitly: *“Solve the following question using the lecture method, step by step.”*

### 7.4 Deliverable PY‑C — 3 classification models on a Kaggle dataset
Combined wording from `knn+naive+bayes+confusion.pdf` and the chat dump:

> *Select a dataset from Kaggle to build three classification models. Implement Decision Tree, KNN, and Naive Bayes. Assess each model using a Confusion Matrix, Accuracy, Precision and Recall.*

**Recommended datasets** (each has a clear binary or multi‑class target):
- *Heart Disease UCI* — binary target.
- *Pima Indians Diabetes* — binary target.
- *Iris* — 3‑class (the easy one — fine for a passing grade).
- *Titanic* — binary target (`Survived`).
- *Mushroom Classification* — binary edible/poisonous.

**Final notebook (`task_classification.ipynb`) — skeleton, fully working:**
```python
# ============================================================
#  Data Mining – Final Task: Decision Tree vs KNN vs Naive Bayes
# ============================================================
import os, pandas as pd, numpy as np, matplotlib.pyplot as plt, seaborn as sns
from sklearn.model_selection import train_test_split
from sklearn.preprocessing   import StandardScaler, LabelEncoder
from sklearn.tree            import DecisionTreeClassifier, plot_tree
from sklearn.neighbors       import KNeighborsClassifier
from sklearn.naive_bayes     import GaussianNB
from sklearn.metrics import (accuracy_score, precision_score, recall_score,
                             f1_score, confusion_matrix, classification_report,
                             ConfusionMatrixDisplay)

# ---------- 1. Load ----------
df = pd.read_csv('datasets/heart.csv')   # change path / target column
target = 'target'

# ---------- 2. Quick EDA ----------
print(df.shape)
print(df.isnull().sum())
df.describe()

# Handle missing values (choose one strategy — here we fillna with mean)
df = df.fillna(df.mean(numeric_only=True))

# Encode categorical columns
for c in df.select_dtypes(include='object').columns:
    df[c] = LabelEncoder().fit_transform(df[c].astype(str))

# ---------- 3. Split ----------
X = df.drop(target, axis=1)
y = df[target]
X_tr, X_te, y_tr, y_te = train_test_split(X, y, test_size=0.25,
                                          stratify=y, random_state=42)

scaler = StandardScaler()
X_tr_s = scaler.fit_transform(X_tr)
X_te_s = scaler.transform(X_te)

# ---------- 4. Models ----------
models = {
    "Decision Tree": (DecisionTreeClassifier(criterion='entropy', random_state=42), X_tr,   X_te),
    "KNN (k=5)"   : (KNeighborsClassifier(n_neighbors=5),                          X_tr_s, X_te_s),
    "Naive Bayes" : (GaussianNB(),                                                  X_tr,   X_te),
}

results = []
for name, (clf, Xtr, Xte) in models.items():
    clf.fit(Xtr, y_tr)
    y_pred = clf.predict(Xte)
    acc  = accuracy_score(y_te,  y_pred)
    prec = precision_score(y_te, y_pred, average='binary' if y.nunique()==2 else 'macro')
    rec  = recall_score(y_te,    y_pred, average='binary' if y.nunique()==2 else 'macro')
    f1   = f1_score(y_te,        y_pred, average='binary' if y.nunique()==2 else 'macro')
    cm   = confusion_matrix(y_te, y_pred)
    print(f"\n=== {name} ===")
    print(cm)
    print(classification_report(y_te, y_pred))
    results.append({'model':name,'accuracy':acc,'precision':prec,'recall':rec,'f1':f1})

    fig, ax = plt.subplots(figsize=(4,4))
    ConfusionMatrixDisplay(cm, display_labels=np.unique(y)).plot(ax=ax, cmap='Blues')
    ax.set_title(name)

# ---------- 5. Compare ----------
res_df = pd.DataFrame(results).set_index('model')
print(res_df.round(3))
res_df.plot(kind='bar', figsize=(8,4), ylim=(0,1))
plt.title("Model comparison"); plt.ylabel("score"); plt.show()
```
**Markdown cells you must add** (the rubric expects them):
1. Dataset description + URL.
2. Why you chose this dataset.
3. Brief explanation of each algorithm (1 paragraph each — copy from §6/§7 above).
4. Confusion matrix interpretation per model.
5. Final comparison sentence — “Model X scored highest on F1 because…”.

---

## 8. Excel Task 1 — 5 business tables

> **Reference:** chat dump 10/4/2025

You can use **any business idea** (a phone shop, a bakery, a clothes store…). All five tables go into the **same workbook**, one sheet each. Save as `BusinessSystem.xlsx`.

### 8.1 Sheet `Product`
Columns: `Product_ID | Product_Name | Category | Unit_Price | Stock_Quantity | Stock_Value | Stock_Status`
- `Stock_Value` cell (e.g. F2): `=D2*E2`
- Average price (anywhere off the table): `=AVERAGE(D2:D100)`
- `Stock_Status`: `=IF(E2<10,"Reorder","Sufficient")`

### 8.2 Sheet `Sales`
Columns: `Sale_ID | Product_ID | Quantity_Sold | Unit_Price | Total_Sale | Sale_Date | Sale_Flag`
- `Total_Sale`: `=C2*D2`
- Total revenue: `=SUM(E2:E1000)`
- `Sale_Flag`: `=IF(E2>5000,"High","Normal")`

### 8.3 Sheet `Customers`
Columns: `Customer_ID | Customer_Name | City | Contact_Number | Total_Purchases | Loyalty`
- Total purchases per customer (when you also have a Sales sheet): `=SUMIF(Sales!B:B, A2, Sales!E:E)` *(if Sales `Product_ID` matched a customer; for customer‑linked sales add a `Customer_ID` column to Sales).*
- Customers per city (helper cell): `=COUNTIF(C:C,"Mansoura")`
- `Loyalty`: `=IF(E2>10000,"Loyal","Regular")`

### 8.4 Sheet `Purchases`
Columns: `Purchase_ID | Supplier_Name | Product_ID | Quantity_Purchased | Unit_Cost | Total_Cost | Purchase_Date | Order_Type`
- `Total_Cost`: `=D2*E2`
- Total purchase expenses: `=SUM(F2:F1000)`
- `Order_Type`: `=IF(F2>10000,"Bulk","Normal")`

### 8.5 Sheet `Expenses`
Columns: `Expense_ID | Expense_Type | Amount | Date | Notes | Flag`
- Total expenses: `=SUM(C2:C1000)`
- Average per category: `=AVERAGEIF(B:B,"Salaries",C:C)`
- `Flag`: `=IF(C2>2000,"Check","OK")`

> **Tip**: type at least 8‑10 fake rows in each sheet. Empty tables get marked down.

---

## 9. Excel Task 2 — Advanced formulas, What‑If, Goal Seek, Pivots, Dashboard

### 9.1 Part 1 — Advanced formulas
| # | Where | Formula |
|---|---|---|
| 1 | `Sales!G2` (Category) | `=VLOOKUP(B2, Product!A:E, 3, FALSE)` |
|   | `Sales!H2` (Stock_Quantity) | `=VLOOKUP(B2, Product!A:E, 5, FALSE)` |
| 2 | `Sales!I2` (Contact_Number) | `=INDEX(Customers!D:D, MATCH(<Customer_ID col>, Customers!A:A, 0))` |
|   | `Sales!J2` (City)           | `=INDEX(Customers!C:C, MATCH(<Customer_ID col>, Customers!A:A, 0))` |
| 3 | `Product!H2` (Remaining)    | `=E2 - SUMIF(Sales!B:B, A2, Sales!C:C)` |
| 4 | Helper sheet                | `=SUMIF(Purchases!B:B, "Supplier1", Purchases!F:F)` |
| 5 | `Sales!K2` (Profit Margin)  | `=(E2 - VLOOKUP(B2, Purchases!C:F, 4, FALSE))/E2` |
| 6 | Customers ranking column    | `=RANK(E2, $E$2:$E$100, 0)` then filter rank ≤ 5 |
| 7 | Helper                      | `=AVERAGEIF(Purchases!B:B, "Supplier1", Purchases!D:D)` |
| 8 | Product profit flag         | `=IF((<sell>-<cost>)<0, "Negative", "Positive")` |

### 9.2 Part 2 — What‑If analysis
- **Stock value drop 20 %**: in a copy column, `=Stock_Quantity*0.8`. Then recompute `Stock_Value` and SUM.
- **Top‑3 unit price scenarios**: `Data → What‑If Analysis → Scenario Manager`. Add 3 scenarios (`+5%`, `+10%`, `+15%`) on the chosen `Unit_Price` cells. Compare totals via *Summary report*.
- **Purchases unit cost +10 %**: same Scenario Manager idea on `Unit_Cost`.
- **City sales after adding 3 customers**: append rows in Customers, refresh `COUNTIF` and `SUMIF`.
- **Cut 10 % of non‑essentials**: add a column `New_Amount=IF(Essential="No", Amount*0.9, Amount)`, sum it.

### 9.3 Part 3 — Goal Seek (one row at a time)
Open `Data → What‑If Analysis → Goal Seek` and fill the dialog:

| Goal | Set cell | To value | By changing cell |
|---|---|---|---|
| Customer becomes Loyal | a customer’s `Total_Purchases` | 10001 | their `Quantity_Sold` count cell |
| Sales target 1500 profit | `Profit_per_Sale` | 1500 | `Unit_Price` |
| Purchase ≤ 50 000 | `Total_Cost` | 50000 | `Unit_Cost` |
| Total expenses ≤ 70 000 | `SUM(Amount)` | 70000 | the variable monthly expense cell |
| Stock_Value 60 000 (no qty change) | `Stock_Value` | 60000 | `Unit_Price` |

Take a screenshot of each Goal Seek dialog *before clicking OK* — your TA may ask for them.

### 9.4 Part 4 — Pivot tables & charts
1. Click any cell inside `Sales`. `Insert → PivotTable → New Worksheet`.
2. Drag fields:
   - **Rows**: `Category` (from Product, after merging via VLOOKUP).
   - **Values**: `Sum of Total_Sale`, `Sum of Profit`.
3. Add a **calculated field**: `PivotTable Analyze → Fields, Items & Sets → Calculated Field` → name `Profit Margin %` → formula `=Profit/Total_Sale*100`.
4. Repeat for: Monthly Sales per Product (Rows: Sale_Date grouped by Month; Cols: Product_Name).
5. Repeat for Total Purchases per Category.
6. **Pivot Charts**: with the pivot selected, `Insert → PivotChart`:
   - **Column**: Monthly Sales per Product.
   - **Pie**: Profit contribution per Category.
   - **Line**: Total Expenses over Months.

### 9.5 Part 5 — Dashboard sheet
Create a new sheet `Dashboard`. Lay out:
- Three **KPI cards** (just big formulas in styled cells):
  - `Total Profit  = SUM(Sales!Profit)`
  - `Avg Profit Margin = AVERAGE(Sales!Margin)`
  - `Total Remaining Stock = SUM(Product!Remaining)`
- Cut & paste the three pivot charts.
- Add **Slicers** (`PivotChart → Insert Slicer`) on `Category` and `Sale_Date (Month)` so you can filter all charts at once. *That is the “interactive” touch graders love.*

---

## 10. Database Task — SQL script

> **Reference:** chat dump 11/22/2025 + 12/14/2025

Open MySQL Workbench, connect to local server, click **File → New SQL Tab**. Paste the script below, run **section by section** (`Ctrl+Shift+Enter`).

### 10.1 Create database & tables
```sql
-- Task 1 ─ Create the Database
CREATE DATABASE IF NOT EXISTS Business_DB;
USE Business_DB;

-- 2. Product
CREATE TABLE Product (
    Product_ID      INT PRIMARY KEY,
    Product_Name    VARCHAR(100) NOT NULL,
    Category        VARCHAR(50),
    Unit_Price      DECIMAL(10,2) CHECK (Unit_Price      >= 0),
    Stock_Quantity  INT           CHECK (Stock_Quantity  >= 0)
);

-- 3. Customers
CREATE TABLE Customers (
    Customer_ID      INT PRIMARY KEY,
    Customer_Name    VARCHAR(100) NOT NULL,
    City             VARCHAR(50),
    Contact_Number   VARCHAR(20),
    Total_Purchases  DECIMAL(12,2) DEFAULT 0
);

-- 4. Sales
CREATE TABLE Sales (
    Sale_ID         INT PRIMARY KEY,
    Product_ID      INT,
    Customer_ID     INT,
    Quantity_Sold   INT           CHECK (Quantity_Sold >= 0),
    Unit_Price      DECIMAL(10,2) CHECK (Unit_Price    >= 0),
    Total_Sale      DECIMAL(12,2) CHECK (Total_Sale    >= 0),
    Sale_Date       DATE,
    FOREIGN KEY (Product_ID)  REFERENCES Product(Product_ID),
    FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID)
);

-- 5. Purchases
CREATE TABLE Purchases (
    Purchase_ID         INT PRIMARY KEY,
    Supplier_Name       VARCHAR(100) NOT NULL,
    Product_ID          INT,
    Quantity_Purchased  INT           CHECK (Quantity_Purchased >= 0),
    Unit_Cost           DECIMAL(10,2) CHECK (Unit_Cost          >= 0),
    Total_Cost          DECIMAL(12,2) CHECK (Total_Cost         >= 0),
    Purchase_Date       DATE,
    FOREIGN KEY (Product_ID) REFERENCES Product(Product_ID)
);

-- 6. Expenses
CREATE TABLE Expenses (
    Expense_ID    INT PRIMARY KEY,
    Expense_Type  VARCHAR(50),
    Amount        DECIMAL(12,2) CHECK (Amount >= 0),
    Date          DATE,
    Notes         VARCHAR(255)
);
```

### 10.2 Task 2 — Add foreign keys (alternative if you didn’t add them inline)
```sql
ALTER TABLE Sales
    ADD CONSTRAINT fk_sales_product
    FOREIGN KEY (Product_ID) REFERENCES Product(Product_ID);

ALTER TABLE Sales
    ADD CONSTRAINT fk_sales_customer
    FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID);

ALTER TABLE Purchases
    ADD CONSTRAINT fk_purchases_product
    FOREIGN KEY (Product_ID) REFERENCES Product(Product_ID);
```

### 10.3 Task 3 — Insert sample data
```sql
INSERT INTO Product VALUES
 (1,'iPhone 15','Phones',45000,30),
 (2,'Galaxy S24','Phones',38000,15),
 (3,'AirPods Pro','Accessories',7500,80);

INSERT INTO Customers VALUES
 (1,'Omar Ammar','Mansoura','01000000001',0),
 (2,'Aya Nabil','Cairo','01000000002',0);

INSERT INTO Sales (Sale_ID, Product_ID, Customer_ID, Quantity_Sold, Unit_Price, Total_Sale, Sale_Date)
VALUES (101, 1, 1, 2, 45000, 2*45000, '2026-04-15');
```

### 10.4 Task 4 — Queries
```sql
-- 13
SELECT * FROM Product WHERE Stock_Quantity < 10;

-- 14
SELECT * FROM Sales WHERE Sale_Date BETWEEN '2026-01-01' AND '2026-06-30';

-- 15
SELECT * FROM Customers WHERE City = 'Mansoura';

-- 16
SELECT * FROM Expenses WHERE Amount > 2000;

-- 17  Sales × Product
SELECT p.Product_Name, s.Quantity_Sold, s.Total_Sale, s.Sale_Date
FROM   Sales s INNER JOIN Product p ON s.Product_ID = p.Product_ID;

-- 18  Sales × Customers (total per customer)
SELECT c.Customer_Name, SUM(s.Total_Sale) AS Total_Purchases
FROM   Sales s INNER JOIN Customers c ON s.Customer_ID = c.Customer_ID
GROUP BY c.Customer_Name;

-- 19  Purchases × Product
SELECT pu.Supplier_Name, p.Product_Name, pu.Total_Cost
FROM   Purchases pu INNER JOIN Product p ON pu.Product_ID = p.Product_ID;

-- 20
SELECT Product_Name, (Unit_Price * Stock_Quantity) AS Stock_Value FROM Product;

-- 21
SELECT SUM(Total_Sale) AS Total_Revenue FROM Sales;

-- 22
SELECT SUM(Amount) AS Total_Expenses FROM Expenses;
```

Save the whole thing as `business_db.sql` and submit it together with a screenshot of the database schema diagram (`Database → Reverse Engineer…`).

---

## 11. Submission checklist

| Deliverable | File | Status |
|---|---|---|
| **Excel project** (Tasks 1 + 2) | `BusinessSystem.xlsx` (sheets: Product, Sales, Customers, Purchases, Expenses, Pivots, Dashboard) | ☐ |
| **SQL script** (Task 3) | `business_db.sql` + schema screenshot | ☐ |
| **Section 1 basics** | `section1_basics.ipynb` (3 assignments) | ☐ |
| **Section 3 Pandas task** | `task_pandas.ipynb` on a Kaggle dataset | ☐ |
| **Section 5 Apriori task** | `task_apriori.ipynb` (Apriori + FP‑Growth + rules) | ☐ |
| **Section 7 Classification task** | `task_classification.ipynb` (Decision Tree + KNN + Naive Bayes + confusion matrix) | ☐ |
| **Hand‑solved confusion matrix** | a markdown cell showing TP/TN/FP/FN, P, N, Accuracy, Recall, Precision | ☐ |

For every notebook:
- Filename starts with your name + section, e.g. `Omar_Ammar_T4_classification.ipynb`.
- First markdown cell: **Name, Department, Section, Group, Date, Dataset URL**.
- Last cell: a one‑paragraph summary.
- Restart the kernel and run *all* cells once before submitting (`Kernel → Restart & Run All`).

---

## 12. Quick troubleshooting

| Error | Cause / fix |
|---|---|
| `ModuleNotFoundError: mlxtend` | `!pip install mlxtend` then restart kernel |
| `ValueError: cannot use mean() on an object dtype` | Drop / encode object columns first (`pd.get_dummies` or `LabelEncoder`) |
| `KNN gives bad accuracy` | Forgot to **scale** features. Use `StandardScaler` before fitting |
| Excel `#N/A` from VLOOKUP | Lookup column must be the **leftmost** column of the lookup range; range_lookup should be `FALSE` |
| MySQL `ERROR 1452: Cannot add or update a child row` | You inserted into Sales/Purchases with a `Product_ID` that doesn’t exist in Product yet — insert parents first |
| `read_csv` UnicodeDecodeError | Add `encoding='latin-1'` or `encoding='utf-8-sig'` |

---

## 13. References (the exact files you sent)
- `Section+1_Data+Mining.pdf` — Python fundamentals & Pandas basics
- `Section+2_Data+Mining.pdf` — Importing data
- `Section+3_+Data+Mining.pdf` + `Section+3_Data+Mining_notebook.html` — Pandas manipulation on Iris
- `missing_values.html` — Handling NaN
- `Section+5_Data+Mining_Frequent-Itemset.pdf` + `Section_5_…Apriori_FB_Growth_Algorithms_3.html` + `sec_5.pdf` — Apriori, FP‑Growth, association rules
- `Section+6_Data+Mining_Classification.pdf` — Decision Trees & Information Gain
- `Section+7_+Classification_part+2.pdf` — KNN, Naive Bayes, confusion matrix
- `knn+naive+bayes+confusion.pdf` — extra worked example + Tasks 1 & 2 statement
- `data+mining+chat+dump.txt` — Dr. Aya’s & Eng. Taher’s WhatsApp announcements with all task statements

Good luck — once you finish all 7 deliverables you have everything the course rubric asks for.
