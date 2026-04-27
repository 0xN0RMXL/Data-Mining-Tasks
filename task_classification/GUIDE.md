# Classification Task Guide (Sections 6 & 7)
> Eng. Taher's task: *"Select a dataset from Kaggle to build three classification models. Implement Decision Tree, KNN, and Naive Bayes. Assess each model using a Confusion Matrix, Accuracy, Precision and Recall."*

This notebook also contains the **hand-solved confusion matrix** Task 1 from `knn+naive+bayes+confusion.pdf` (the small actual/predicted table at the end of the PDF).

## Required program
- **Anaconda** (Python 3.11+).
- Libraries (all ship with Anaconda):
  ```bash
  pip install pandas numpy matplotlib scikit-learn
  ```

## Open & run
1. **Anaconda Navigator → Launch Jupyter Notebook.**
2. Open `task_classification.ipynb`.
3. `Kernel → Restart & Run All` — finishes in < 10 seconds.

---

## What the notebook does

1. **Loads Iris** (built into sklearn — no Kaggle download required).
2. **Quick EDA** — shape, class balance, missing-value check, `describe()`.
3. **Train / test split** (70 / 30, stratified) and **feature scaling** (StandardScaler) for KNN.
4. **Trains three classifiers**:
   - `DecisionTreeClassifier(criterion='entropy')`
   - `KNeighborsClassifier(n_neighbors=5)` on scaled features
   - `GaussianNB()`
5. For each model: prints **confusion matrix**, full `classification_report` (precision/recall/F1), and renders a `ConfusionMatrixDisplay` with matplotlib.
6. **Compares** all three models in a single bar chart of Accuracy / Precision / Recall / F1.
7. **Visualises the Decision Tree** with `plot_tree`.
8. **Solves the hand exercise** from the PDF:
   - Counts: TP=3, TN=4, FP=2, FN=1.
   - Verifies: Accuracy=0.70, Recall=0.75, Precision=0.60, F1=0.667.

---

## Concepts (cheat sheet)

### Confusion matrix
```
                Pred Pos     Pred Neg
Actual Pos       TP           FN
Actual Neg       FP           TN
```
- **Accuracy**  = (TP + TN) / (TP + TN + FP + FN)
- **Precision** = TP / (TP + FP)
- **Recall**    = TP / (TP + FN)
- **F1**        = 2 · Precision · Recall / (Precision + Recall)
- **P** (positives) = TP + FN
- **N** (negatives) = TN + FP

### Decision Tree
- **Root** — first split. **Internal** — decision tests. **Leaf** — class label.
- Picks the attribute with the highest **Information Gain** (= entropy reduction).
- `H(S) = − Σ p_i log₂ p_i`. Lower is better.

### KNN
- New point ← majority class among its `K` nearest training neighbours (Euclidean distance by default).
- **Always scale features first** — Euclidean distance is dominated by large-scale columns.

### Naive Bayes
- Bayes: `P(c|x) = P(x|c) · P(c) / P(x)`.
- "Naive" = assumes features are conditionally independent given the class.
- `GaussianNB` for continuous features; `MultinomialNB` for word counts; `BernoulliNB` for binary features.

---

## Switch to a Kaggle dataset (optional)

In **cell 2**, replace the `load_iris(...)` block with a CSV loader and set `target` to your label column:

```python
import pandas as pd
df = pd.read_csv('heart.csv')
target = 'target'                       # name of the label column
```

If your dataset has categorical features:

```python
from sklearn.preprocessing import LabelEncoder
for c in df.select_dtypes(include='object').columns:
    df[c] = LabelEncoder().fit_transform(df[c].astype(str))
```

(Already included in the notebook — it runs unchanged on either Iris or a tabular Kaggle dataset.)

**Recommended Kaggle datasets** (each has a clear binary or 3-class target):
- *Heart Disease UCI* — binary
- *Pima Indians Diabetes* — binary
- *Titanic* — binary (`Survived`)
- *Mushroom Classification* — binary
- *Iris* — 3-class (default)

---

## Common errors

| Symptom | Fix |
|---|---|
| `ValueError: could not convert string to float` (KNN/NB) | A categorical column wasn't encoded. Use the `LabelEncoder` loop above. |
| Confusion matrix all zeros except one cell | Severely imbalanced classes — try `stratify=y` in `train_test_split` (already done) or use class weights. |
| KNN accuracy stuck at chance level | You forgot to scale features. The notebook already calls `StandardScaler`. |
| `plot_tree` figure is too small | Increase `plt.figure(figsize=(20, 10))` before the call. |
| `ValueError: Target is multiclass but average='binary'` | The notebook auto-detects this and sets `average='macro'` for ≥3 classes. |

---

## Submission tips

- Add a paragraph at the end of the notebook that picks the best model **with reasoning** ("KNN scored highest F1 = 0.96 because…"). TAs grade interpretation, not raw numbers.
- Take a screenshot of each confusion-matrix figure and paste it into the markdown cell above the corresponding model's table — makes the report easier to grade.
- The hand-solved exercise is already inside the notebook; don't remove it.
- Run-all once more before submission so every output is current.
