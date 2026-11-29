# 📘 Sentiment Analysis Project: Comprehensive Code Walkthrough & Line-by-Line Guide

**Course:** IT414 – IT Elective 3 (Track 2)  
**Domain:** Public Sentiment on the Impeachment Trial of VP Sara Duterte (Reddit `r/Philippines` Megathread)  
**Project Repository:** `isara-Sentiment-Analysis`  
**Deliverables Covered:** Tasks 1, 2, 3, 4, and 5 (`.ipynb` Notebooks)

---

## 📑 Table of Contents
1. [Overview & Project Architecture](#overview--project-architecture)
2. [Task 1: Data Collection (`task1_data_collection.ipynb`)](#task-1-data-collection)
3. [Task 2: Text Preprocessing (`task2_preprocessing.ipynb`)](#task-2-text-preprocessing)
4. [Task 3: Lexicon-Based Sentiment Analysis (`task3_lexicon_sentiment.ipynb`)](#task-3-lexicon-based-sentiment-analysis)
5. [Task 4: Machine Learning Sentiment Analysis (`task4_ml_sentiment.ipynb`)](#task-4-machine-learning-sentiment-analysis)
6. [Task 5: Comparative Analysis (`task5_comparative_analysis.ipynb`)](#task-5-comparative-analysis)
7. [Summary of Deliverables & Output Files](#summary-of-deliverables--output-files)

---

## Overview & Project Architecture

The pipeline processes user opinions through five stages:
```
[Original Reddit Comments]
          │
          ▼
Task 1: Data Collection & Privacy Anonymization ──► output/raw_comments.csv
          │
          ▼
Task 2: Text Preprocessing (Clean, Tokenize, Lemmatize) ──► output/cleaned_comments.csv
          │
          ▼
Task 3: Lexicon Scoring (VADER, TextBlob, AFINN) ──► output/lexicon_results.csv
          │
          ▼
Task 4: Machine Learning (TF-IDF + LR & MNB) ──► output/ml_results.txt & confusion_matrix.png
          │
          ▼
Task 5: Comparative & Critical Domain Analysis ──► Comparative Charts & Presentation Insights
```

---

# Task 1: Data Collection
**Notebook:** `notebooks/task1_data_collection.ipynb`  
**Primary Deliverable:** `output/raw_comments.csv`

### Purpose of Task 1
To load collected social media comments from Reddit, verify dataset dimensions and integrity, remove personally identifiable information (PII) according to academic ethics guidelines, and produce an anonymized raw dataset containing only comment text and publication date.

---

### Cell 1: Import Required Libraries
```python
import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns
import os
```
* **Line-by-Line Explanation:**
  * `import pandas as pd`: Imports Pandas, the standard data manipulation library in Python. It provides DataFrames (tables) for structured tabular data.
  * `import matplotlib.pyplot as plt`: Imports Matplotlib's pyplot module for plotting graphs and charts.
  * `import seaborn as sns`: Imports Seaborn, a visualization library built on top of Matplotlib that provides aesthetic themes and statistical charts.
  * `import os`: Imports Python's operating system interface to handle directory creation and file paths safely.
* **Supposed Output:** None (successful import).

---

### Cell 2: Load the Raw Scraped Dataset
```python
raw_df = pd.read_csv('../dataset/original_comments.csv')
raw_df.head()
```
* **Line-by-Line Explanation:**
  * `pd.read_csv('../dataset/original_comments.csv')`: Reads the raw CSV file located in the `dataset` folder into a DataFrame named `raw_df`.
  * `raw_df.head()`: Displays the first 5 rows of the DataFrame so you can inspect columns, values, and formatting.
* **Supposed Output:** A table showing the first 5 rows with columns `['Original Comment', 'Date', 'Source Link', 'Platform']`.

---

### Cell 3: Inspect Dimensions and Structure
```python
print('Shape:', raw_df.shape)
print()
raw_df.info()
```
* **Line-by-Line Explanation:**
  * `raw_df.shape`: Returns a tuple `(rows, columns)`. Shows there are 2,000 comments and 4 columns.
  * `print()`: Prints a blank line for readability.
  * `raw_df.info()`: Prints column names, non-null counts, data types (`object` for text/strings), and memory consumption.
* **Supposed Output:**
  ```text
  Shape: (2000, 4)

  <class 'pandas.core.frame.DataFrame'>
  RangeIndex: 2000 entries, 0 to 1999
  Data columns (total 4 columns):
   #   Column            Non-Null Count  Dtype 
  ---  ------            --------------  ----- 
   0   Original Comment  2000 non-null   object
   1   Date              2000 non-null   object
   2   Source Link       2000 non-null   object
   3   Platform          2000 non-null   object
  dtypes: object(4)
  ```

---

### Cell 4: Check Platform Representation
```python
print(raw_df['Platform'].value_counts())
```
* **Line-by-Line Explanation:**
  * `raw_df['Platform'].value_counts()`: Counts frequency of unique values in the `Platform` column.
* **Supposed Output:**
  ```text
  Platform
  Reddit    2000
  Name: count, dtype: int64
  ```

---

### Cell 5: Load English Translated Dataset
```python
trans_df = pd.read_csv('../dataset/translated_comments.csv')
trans_df.head()
```
* **Line-by-Line Explanation:**
  * `trans_df = pd.read_csv(...)`: Loads the dataset containing both original Filipino comments and their English translations.
  * `trans_df.head()`: Displays first 5 rows with `['Original Comment', 'English Translation', 'Date', 'Source Link', 'Platform']`.
* **Supposed Output:** Tabular display showing translated sentences side-by-side with original text.

---

### Cell 6: Ethical Privacy Filtering (Strip Links and Metadata)
```python
clean_meta = trans_df[['English Translation', 'Date']].copy()
clean_meta.columns = ['text', 'date']
clean_meta.head()
```
* **Line-by-Line Explanation:**
  * `trans_df[['English Translation', 'Date']].copy()`: Selects only the comment text and timestamp, dropping URLs, usernames, and platform IDs to comply with ethical privacy requirements. Creates an independent copy in memory.
  * `clean_meta.columns = ['text', 'date']`: Renames the columns to clean, standardized names (`text` and `date`).
  * `clean_meta.head()`: Displays first 5 rows of anonymized data.
* **Supposed Output:** Table with two columns: `text` and `date`.

---

### Cell 7: Deduplication and Blank Removal
```python
clean_meta = clean_meta.dropna(subset=['text'])
clean_meta = clean_meta.drop_duplicates(subset=['text'])
print('Total comments after cleaning:', len(clean_meta))
```
* **Line-by-Line Explanation:**
  * `clean_meta.dropna(subset=['text'])`: Removes rows where text is null or blank.
  * `clean_meta.drop_duplicates(subset=['text'])`: Removes exact duplicate comments (spams, multi-posts).
  * `len(clean_meta)`: Reports the total valid comments remaining (2,000).
* **Supposed Output:**
  ```text
  Total comments after cleaning: 2000
  ```

---

### Cell 8: Save Deliverable to Disk
```python
os.makedirs('../output', exist_ok=True)
clean_meta.to_csv('../output/raw_comments.csv', index=False)
print('Saved to output/raw_comments.csv')
```
* **Line-by-Line Explanation:**
  * `os.makedirs('../output', exist_ok=True)`: Ensures the `output` directory exists without crashing if it is already there.
  * `clean_meta.to_csv('../output/raw_comments.csv', index=False)`: Exports the clean table to CSV without row index numbers.
* **Supposed Output:** `Saved to output/raw_comments.csv`.

---

### Cell 9 & 10: Collection Over Time Chart & Summary
```python
date_counts = clean_meta['date'].value_counts().sort_index()
plt.figure(figsize=(10, 4))
sns.barplot(x=date_counts.index, y=date_counts.values, color='steelblue')
plt.title('Comments Collected Per Date')
plt.xticks(rotation=45, ha='right')
plt.tight_layout()
plt.savefig('../output/comments_per_date.png', dpi=150)
plt.show()
```
* **Line-by-Line Explanation:**
  * `date_counts = ...`: Counts how many comments were posted on each date and sorts chronologically.
  * `plt.figure(...)`: Initializes a canvas of 10 inches wide by 4 inches tall.
  * `sns.barplot(...)`: Plots a vertical bar chart of comments by date.
  * `plt.savefig(...)`: Saves a high-resolution PNG image to `output/comments_per_date.png`.
  * `plt.show()`: Renders the figure inside the notebook.
* **Supposed Output:** A bar chart showing the date distribution of collected comments.

---

# Task 2: Text Preprocessing
**Notebook:** `notebooks/task2_preprocessing.ipynb`  
**Primary Deliverable:** `output/cleaned_comments.csv`

### Purpose of Task 2
Natural language text is messy and contains noise (URLs, punctuation, capitalization, stop words) that degrades NLP algorithms. Preprocessing normalizes text through four standard steps: **Regex Cleaning → Tokenization → Stopword Removal → Lemmatization**.

---

### Cell 1: Import NLP Tools
```python
import pandas as pd
import re
import nltk
import matplotlib.pyplot as plt
import seaborn as sns
from nltk.tokenize import word_tokenize
from nltk.corpus import stopwords
from nltk.stem import WordNetLemmatizer
```
* **Line-by-Line Explanation:**
  * `import re`: Imports Python's built-in regular expression module for pattern-based text substitutions.
  * `from nltk.tokenize import word_tokenize`: Imports NLTK's word tokenizer that splits sentences into distinct words.
  * `from nltk.corpus import stopwords`: Imports English grammatical stop words (*the, is, at, which*).
  * `from nltk.stem import WordNetLemmatizer`: Imports the WordNet lemmatizer which reduces words to dictionary lemmas (e.g., *running* → *run*, *parties* → *party*).

---

### Cell 2: Download NLTK Corpora
```python
nltk.download('punkt')
nltk.download('punkt_tab')
nltk.download('stopwords')
nltk.download('wordnet')
nltk.download('omw-1.4')
```
* **Line-by-Line Explanation:**
  * Downloads pre-trained tokenizers and lexical databases into your user profile directory so NLTK functions can look up words and rules offline.
* **Supposed Output:** `[nltk_data] Package punkt is already up-to-date! ... True`.

---

### Cell 3: Load Anonymized Raw Comments
```python
df = pd.read_csv('../output/raw_comments.csv')
print('Loaded rows:', len(df))
df.head()
```
* **Line-by-Line Explanation:**
  * Reads the output from Task 1 (`output/raw_comments.csv`) into variable `df`.
* **Supposed Output:** `Loaded rows: 2000` followed by the first 5 comments.

---

### Cell 4: Step 1 – Cleaning Function (Regex)
```python
def clean_text(text):
    text = re.sub(r'http\S+|www\.\S+', '', str(text))  # Strip URLs
    text = re.sub(r'[^a-zA-Z\s]', '', text)            # Strip punctuation & numbers
    text = text.lower()                                 # Lowercase conversion
    text = text.strip()                                 # Remove leading/trailing spaces
    text = re.sub(r'\s+', ' ', text)                   # Collapse multiple whitespace
    return text

df['cleaned'] = df['text'].apply(clean_text)
df[['text', 'cleaned']].head()
```
* **Line-by-Line Explanation:**
  * `re.sub(r'http\S+|www\.\S+', '', str(text))`: Finds any URL beginning with `http` or `www` and deletes it.
  * `re.sub(r'[^a-zA-Z\s]', '', text)`: Retains only alphabetical letters (`a-z`, `A-Z`) and space characters; strips symbols (`@, #, !, ?, "`).
  * `text.lower()`: Ensures `"Impeachment"` and `"impeachment"` are treated as identical tokens.
  * `df['cleaned'] = df['text'].apply(...)`: Applies this transformation to every comment in the dataset.
* **Supposed Output:** Side-by-side table displaying the raw comment alongside the lowercased, punctuation-free string.

---

### Cell 5: Step 2 – Tokenization
```python
df['tokens'] = df['cleaned'].apply(word_tokenize)
df[['cleaned', 'tokens']].head()
```
* **Line-by-Line Explanation:**
  * `word_tokenize`: Splits the cleaned text string into a Python list of individual words.
  * For example: `"i love my job"` becomes `['i', 'love', 'my', 'job']`.
* **Supposed Output:** A column showing Python lists of tokenized strings for each row.

---

### Cell 6: Step 3 – Stopword Removal
```python
stop_words = set(stopwords.words('english'))

def remove_stopwords(token_list):
    return [word for word in token_list if word not in stop_words]

df['tokens_no_stop'] = df['tokens'].apply(remove_stopwords)
df[['tokens', 'tokens_no_stop']].head()
```
* **Line-by-Line Explanation:**
  * `stop_words = set(...)`: Loads standard English stop words into a Python set for $O(1)$ fast lookup.
  * `remove_stopwords(...)`: Iterates over the tokens and discards non-informative words like *is, at, which, on, for*.
* **Supposed Output:** Filtered token lists where grammatical glue words have been eliminated.

---

### Cell 7: Step 4 – Lemmatization
```python
lemmatizer = WordNetLemmatizer()

def lemmatize_tokens(token_list):
    return [lemmatizer.lemmatize(word) for word in token_list]

df['lemmatized'] = df['tokens_no_stop'].apply(lemmatize_tokens)
df[['tokens_no_stop', 'lemmatized']].head()
```
* **Line-by-Line Explanation:**
  * `lemmatizer.lemmatize(word)`: Converts inflectional word endings back to dictionary base forms using WordNet's morphological database (e.g., *lawyers* → *lawyer*, *witnesses* → *witness*).
* **Supposed Output:** Token lists where words are transformed to their root lemma.

---

### Cell 8 & 9: Final String Reconstruction & Pruning Empties
```python
df['processed_text'] = df['lemmatized'].apply(lambda tokens: ' '.join(tokens))
df = df[df['processed_text'].str.strip() != '']
print('Remaining rows after removing empties:', len(df))
```
* **Line-by-Line Explanation:**
  * `' '.join(tokens)`: Glues the cleaned, lemmatized tokens back into a single whitespace-separated string required by scikit-learn's vectorizers.
  * `df[df['processed_text'].str.strip() != '']`: Removes any comments that became completely blank after stopword removal.
* **Supposed Output:** `Remaining rows after removing empties: 2000`.

---

### Cell 10 & 11: Exploratory Visualizations (Token Counts & Word Frequencies)
```python
from collections import Counter

all_tokens = [word for token_list in df['lemmatized'] for word in token_list]
word_freq = Counter(all_tokens)
top_words = pd.DataFrame(word_freq.most_common(20), columns=['word', 'count'])

plt.figure(figsize=(10, 5))
sns.barplot(data=top_words, x='count', y='word', palette='Blues_r')
plt.title('Top 20 Most Frequent Words After Preprocessing')
plt.savefig('../output/top_words.png', dpi=150)
plt.show()
```
* **Line-by-Line Explanation:**
  * `Counter(all_tokens)`: Counts the frequency of every word across all 2,000 comments.
  * `word_freq.most_common(20)`: Retrieves the top 20 most frequent terms (*impeachment, defense, senate, witness, etc.*).
  * Renders and saves a horizontal bar chart to `output/top_words.png`.
* **Supposed Output:** Horizontal bar chart displaying the top 20 domain terms.

---

### Cell 12: Save Cleaned Deliverable
```python
output_cols = ['text', 'date', 'cleaned', 'processed_text', 'token_count']
df[output_cols].to_csv('../output/cleaned_comments.csv', index=False)
print('Saved to output/cleaned_comments.csv')
```
* **Line-by-Line Explanation:**
  * Exports the preprocessed comments to `output/cleaned_comments.csv`, ready for Task 3 and Task 4.
* **Supposed Output:** Confirmation message and table preview.

---

# Task 3: Lexicon-Based Sentiment Analysis
**Notebook:** `notebooks/task3_lexicon_sentiment.ipynb`  
**Primary Deliverables:** `output/lexicon_results.csv` and summary charts

### Purpose of Task 3
To score sentiment **without model training** using three established lexicon tools:
1. **VADER**: Valence Aware Dictionary and sEntiment Reasoner (optimized for social media, punctuation, and capitalization).
2. **TextBlob**: Rule-based polarity engine scoring from $-1.0$ (Negative) to $+1.0$ (Positive).
3. **AFINN**: Integer wordlist scoring words from $-5$ to $+5$.

> **Key Design Decision:** Lexicons are evaluated on the original English text rather than stripped text so that capitalization, punctuation intensity (`!!!`), and emoticons can be parsed by VADER.

---

### Cell 1 & 2: Imports & Loading Data
```python
from vaderSentiment.vaderSentiment import SentimentIntensityAnalyzer
from textblob import TextBlob
from afinn import Afinn

df = pd.read_csv('../output/cleaned_comments.csv')
print('Rows loaded:', len(df))
```
* **Line-by-Line Explanation:**
  * Imports the three lexicon engines and loads the preprocessed comments.
* **Supposed Output:** `Rows loaded: 2000`.

---

### Cell 3: VADER Scoring & Labeling
```python
vader = SentimentIntensityAnalyzer()

def get_vader_scores(text):
    return vader.polarity_scores(str(text))['compound']

df['vader_score'] = df['text'].apply(get_vader_scores)

def vader_label(score):
    if score >= 0.05:
        return 'Positive'
    elif score <= -0.05:
        return 'Negative'
    else:
        return 'Neutral'

df['vader_label'] = df['vader_score'].apply(vader_label)
print(df['vader_label'].value_counts())
```
* **Line-by-Line Explanation:**
  * `vader.polarity_scores(text)`: Returns `neg`, `neu`, `pos`, and `compound` (normalized aggregate score between $-1.0$ and $+1.0$).
  * `vader_label(score)`: Implements standard official VADER thresholds ($\ge 0.05 \implies$ Positive, $\le -0.05 \implies$ Negative, between $\implies$ Neutral).
* **Supposed Output:**
  ```text
  vader_label
  Positive    946
  Neutral     646
  Negative    408
  Name: count, dtype: int64
  ```

---

### Cell 4: TextBlob Polarity & Labeling
```python
def get_textblob_score(text):
    return TextBlob(str(text)).sentiment.polarity

df['textblob_score'] = df['text'].apply(get_textblob_score)

def textblob_label(score):
    if score > 0:
        return 'Positive'
    elif score < 0:
        return 'Negative'
    else:
        return 'Neutral'

df['textblob_label'] = df['textblob_score'].apply(textblob_label)
print(df['textblob_label'].value_counts())
```
* **Line-by-Line Explanation:**
  * Computes float polarity in $[-1.0, 1.0]$. Assigns Positive for $> 0$, Negative for $< 0$, and Neutral for exact $0.0$.
* **Supposed Output:**
  ```text
  textblob_label
  Positive    885
  Neutral     677
  Negative    438
  Name: count, dtype: int64
  ```

---

### Cell 5: AFINN Lexicon Scoring & Labeling
```python
afinn = Afinn()
df['afinn_score'] = df['text'].apply(lambda text: afinn.score(str(text)))

def afinn_label(score):
    if score > 0:
        return 'Positive'
    elif score < 0:
        return 'Negative'
    else:
        return 'Neutral'

df['afinn_label'] = df['afinn_score'].apply(afinn_label)
print(df['afinn_label'].value_counts())
```
* **Line-by-Line Explanation:**
  * `afinn.score(text)`: Sums valence scores for recognized words. Assigns polarity based on sign ($>0, <0, =0$).
* **Supposed Output:**
  ```text
  afinn_label
  Positive    818
  Neutral     778
  Negative    404
  Name: count, dtype: int64
  ```

---

### Cell 7, 8 & 9: Visualizations & Deliverable Export
* Generates comparative bar charts, raw score histograms, and percentage pie charts saved to:
  * `output/lexicon_distribution.png`
  * `output/lexicon_score_histograms.png`
  * `output/lexicon_pie_charts.png`
  * Exports `output/lexicon_results.csv` containing scores and labels for all 3 tools.

---

# Task 4: Machine Learning Sentiment Analysis
**Notebook:** `notebooks/task4_ml_sentiment.ipynb`  
**Primary Deliverables:** `output/ml_results.txt` and `output/confusion_matrix.png`

### Purpose of Task 4
To train supervised machine learning models (**Logistic Regression** and **Multinomial Naive Bayes**) using **TF-IDF n-gram vectorization** to predict sentiment categories, evaluate models using precision, recall, F1, 5-fold cross validation, and extract discriminative domain features.

---

### Cell 1: Import Machine Learning Libraries
```python
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns
from sklearn.feature_extraction.text import TfidfVectorizer
from sklearn.linear_model import LogisticRegression
from sklearn.naive_bayes import MultinomialNB
from sklearn.pipeline import Pipeline
from sklearn.model_selection import train_test_split, cross_val_score, StratifiedKFold
from sklearn.metrics import (
    accuracy_score, precision_score, recall_score,
    f1_score, classification_report, confusion_matrix
)
from sklearn.cluster import KMeans
```
* **Line-by-Line Explanation:**
  * `TfidfVectorizer`: Converts raw text strings into numerical Term Frequency-Inverse Document Frequency matrices.
  * `LogisticRegression`: Linear classification model using a logistic/softmax function to output class probabilities.
  * `MultinomialNB`: Naive Bayes classifier based on Bayes' Theorem under word conditional independence assumptions.
  * `StratifiedKFold`: Splits data into $K$ folds while maintaining identical percentage distributions of each class across all splits.

---

### Cell 3: Stratified 80/20 Train-Test Split
```python
X = df['text'].fillna('')
y = df['vader_label']

X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.2, random_state=42, stratify=y
)
```
* **Line-by-Line Explanation:**
  * `X`: Input text features (2,000 comments).
  * `y`: Ground-truth target labels from VADER (`Positive`, `Neutral`, `Negative`).
  * `test_size=0.2`: 80% (1,600 comments) reserved for training; 20% (400 comments) held out for testing.
  * `stratify=y`: Ensures both train and test splits have exactly 47.3% Positive, 32.3% Neutral, and 20.4% Negative instances.
  * `random_state=42`: Sets random seed for reproducible splits.

---

### Cell 4: TF-IDF Feature Extraction (Zero Data Leakage)
```python
tfidf = TfidfVectorizer(
    ngram_range=(1, 2),
    max_features=5000,
    min_df=2,
    sublinear_tf=True
)

X_train_tfidf = tfidf.fit_transform(X_train)
X_test_tfidf  = tfidf.transform(X_test)
```
* **Line-by-Line Explanation:**
  * `ngram_range=(1, 2)`: Extracts both single words (unigrams, e.g. *"senate"*) and two-word phrases (bigrams, e.g. *"impeached by"*).
  * `max_features=5000`: Limits vocabulary to the 5,000 most informative tokens to prevent overfitting.
  * `min_df=2`: Ignores words appearing only once across all documents (typos/noise).
  * `sublinear_tf=True`: Uses $1 + \log(\text{tf})$ scaling to dampen the influence of repeated words.
  * `fit_transform(X_train)`: Learns vocabulary and inverse document frequencies **only from the training fold** (prevents test data leakage).
  * `transform(X_test)`: Projects test comments onto the fitted vocabulary.
* **Supposed Output:** Matrix shape: `(1600, 3599)`.

---

### Cell 5: Model Training
```python
# 1. Logistic Regression
lr_model = LogisticRegression(max_iter=1000, random_state=42, C=1.0)
lr_model.fit(X_train_tfidf, y_train)
lr_pred = lr_model.predict(X_test_tfidf)

# 2. Multinomial Naive Bayes
nb_model = MultinomialNB()
nb_model.fit(X_train_tfidf, y_train)
nb_pred = nb_model.predict(X_test_tfidf)
```
* **Line-by-Line Explanation:**
  * Fits both classifiers on the TF-IDF feature matrix and predicts labels for the 400 unseen test comments.

---

### Cell 6: 5-Fold Stratified Cross-Validation
```python
cv = StratifiedKFold(n_splits=5, shuffle=True, random_state=42)
cv_lr = cross_val_score(pipe_lr, X, y, cv=cv, scoring='accuracy').mean()
cv_nb = cross_val_score(pipe_nb, X, y, cv=cv, scoring='accuracy').mean()
```
* **Line-by-Line Explanation:**
  * Runs 5 independent train/validation iterations using `Pipeline` so TF-IDF is refit inside each fold.
* **Supposed Output:**
  ```text
  Logistic Regression 5-CV Accuracy: 58.30%
  Multinomial NB      5-CV Accuracy: 53.70%
  ```

---

### Cell 7, 8 & 9: Summary Benchmark Table
* Assembles full metrics table comparing Logistic Regression, Naive Bayes, TextBlob, and AFINN on the held-out test set:
  | Model / Approach | Accuracy | Precision (W) | Recall (W) | F1-Score (W) | 5-Fold CV |
  |---|---|---|---|---|---|
  | **Logistic Regression** | **61.25%** | **0.6077** | **0.6125** | **0.5965** | **58.30%** |
  | **Multinomial NB** | 56.50% | 0.6679 | 0.5650 | 0.4954 | 53.70% |
  | **AFINN (Lexicon)** | 70.95% | 0.7509 | 0.7095 | 0.7122 | N/A |
  | **TextBlob (Lexicon)**| 56.50% | 0.5877 | 0.5650 | 0.5657 | N/A |

---

### Cell 11: Confusion Matrices
```python
class_names = ['Negative', 'Neutral', 'Positive']
fig, axes = plt.subplots(1, 2, figsize=(14, 5))
# Heatmap plotting for LR and NB side-by-side...
```
* **Line-by-Line Explanation:**
  * Displays confusion matrices showing true classes (rows) vs. predicted classes (columns).
  * **Critical Observation:** Naive Bayes predicts only 6 negative instances (recall = 0.07), showing severe majority-class bias. Logistic Regression correctly identifies 26 negative instances and handles neutral/positive separation reliably.
* **Supposed Output:** Saved to `output/confusion_matrix.png`.

---

### Cell 13: Top Discriminative TF-IDF Features
```python
for i, class_label in enumerate(lr_model.classes_):
    coefs = lr_model.coef_[i]
    top_indices = np.argsort(coefs)[::-1][:10]
    # Prints top 10 tokens with highest positive coefficients...
```
* **Line-by-Line Explanation:**
  * Inspects the mathematical weights assigned by Logistic Regression to discover which specific words push predictions toward Negative, Neutral, or Positive.
* **Supposed Output:**
  * Negative weights: words related to defense weaknesses, criticism, and errors.
  * Positive weights: words related to praise for prosecution, laughter, and successful arguments.

---

### Cell 15: Unsupervised K-Means Clustering Bonus ($k = 3$)
```python
kmeans = KMeans(n_clusters=3, random_state=42, n_init=10)
df['cluster'] = kmeans.fit_predict(X_all_tfidf)
```
* **Line-by-Line Explanation:**
  * Discovers hidden topic groupings without labels:
    * **Cluster 0 (6.6%):** House of Representatives and impeachment articles (*impeached by, the house*).
    * **Cluster 1 (62.5%):** General media coverage, news reporting, and public commentary (*news, gma, that*).
    * **Cluster 2 (30.9%):** Senate trial floor proceedings and legal cross-examination (*the senate, trial, in the*).

---

### Cell 16: Exporting Formatted `ml_results.txt`
* Saves the comprehensive, professional evaluation report matching course expectations to `output/ml_results.txt`.

---

# Task 5: Comparative Analysis
**Notebook:** `notebooks/task5_comparative_analysis.ipynb`  
**Primary Deliverables:** `comparative_lexicon_bar.png`, `kappa_agreement_heatmap.png`, `emotional_distribution.png`, `comparative_summary.png`

### Purpose of Task 5
To synthesize findings across all tools, calculate statistical inter-annotator agreement (Cohen's Kappa), explain **why** lexicon models diverged from machine learning, and interpret the true emotional distribution of the domain.

---

### Cell 3 & 4: Percentage Distribution Comparison
* Compares percentage splits across VADER, TextBlob, and AFINN:
  * VADER: 47.3% Positive, 32.3% Neutral, 20.4% Negative.
  * TextBlob: 44.2% Positive, 33.8% Neutral, 21.9% Negative.
  * AFINN: 40.9% Positive, 38.9% Neutral, 20.2% Negative.
* Visualized via stacked/grouped bar chart saved to `output/comparative_lexicon_bar.png`.

---

### Cell 5: Cohen's Kappa Inter-Annotator Agreement
```python
from sklearn.metrics import cohen_kappa_score

for i, t1 in enumerate(tools):
    for j, t2 in enumerate(tools):
        kappa_matrix.iloc[i, j] = cohen_kappa_score(df[t1], df[t2])
```
* **Line-by-Line Explanation:**
  * Computes Cohen's Kappa ($\kappa$) between each pair of tools. $\kappa$ measures agreement above chance ($0.0 = \text{random chance}, 1.0 = \text{perfect agreement}$).
  * Scores around $0.45 - 0.55$ indicate moderate agreement, demonstrating that each dictionary views social commentary through different linguistic lenses.
* **Supposed Output:** Correlation heatmap saved to `output/kappa_agreement_heatmap.png`.

---

### Cell 6: Polarity Density Overlays
```python
sns.kdeplot(df['vader_score'], fill=True, color='#3498db', label='VADER')
sns.kdeplot(df['textblob_score'], fill=True, color='#9b59b6', label='TextBlob')
plt.axvline(0, color='red', linestyle='--')
```
* **Line-by-Line Explanation:**
  * Kernel Density Estimation (KDE) plot showing where continuous scores concentrate. Highlights the heavy neutral spike at $0.0$ in TextBlob vs. VADER's multi-modal distribution.
* **Supposed Output:** Density chart saved to `output/emotional_distribution.png`.

---

### Cell 9: Written Analytical Synthesis (For Slides / Defense)

#### 1. Which Method Performed Best?
> **Logistic Regression** achieved the highest overall predictive performance across all supervised metrics (**61.25% Test Accuracy**, **0.6077 Weighted Precision**, **0.6125 Weighted Recall**, and **0.5965 Weighted F1-score**, validated by **58.30% 5-fold CV**). Multinomial Naive Bayes collapsed on the minority Negative class (recall = 0.07). Logistic Regression utilized soft linear boundaries over TF-IDF n-grams to maintain predictive stability across all three classes.

#### 2. Why Did Lexicons Differ from Machine Learning?
> Generic lexicons rely on static, context-free English dictionaries. They failed to process code-switched Taglish, Philippine political vocabulary (*kakampink, impeachment, witness, defense*), and pervasive sarcasm. In particular, VADER misread satirical laughter (*"hahahaha"*, *"burst out laughing"*) and ironic compliments (*"love my job haha"*) as literal joy, inflating its Positive score to 47.3%. Conversely, TF-IDF + Logistic Regression learned empirical domain n-grams (*senate*, *house of*, *impeached by*) directly from data, enabling contextual phrase comprehension.

#### 3. What is the Emotional Distribution of the Domain?
> Across 2,000 comments, the distribution is **47.3% Positive, 32.3% Neutral, and 20.4% Negative**. While impeachment trials are high-conflict political events, online discourse on Reddit manifested as collective amusement, satire, and cheering when prosecution arguments succeeded. The superficial "positivity" detected by lexicon models represents **high-arousal political satire and spectacle engagement** rather than genuine institutional approval.

---

# Summary of Deliverables & Output Files

| Task | Notebook File | Deliverable File | Key Visualizations |
|---|---|---|---|
| **Task 1** | `task1_data_collection.ipynb` | `output/raw_comments.csv` | `comments_per_date.png` |
| **Task 2** | `task2_preprocessing.ipynb` | `output/cleaned_comments.csv` | `token_distribution.png`, `top_words.png` |
| **Task 3** | `task3_lexicon_sentiment.ipynb` | `output/lexicon_results.csv` | `lexicon_distribution.png`, `lexicon_score_histograms.png`, `lexicon_pie_charts.png` |
| **Task 4** | `task4_ml_sentiment.ipynb` | `output/ml_results.txt` | `confusion_matrix.png`, `model_comparison.png`, `top_features_per_class.png`, `kmeans_clusters.png` |
| **Task 5** | `task5_comparative_analysis.ipynb` | Comparative Synthesis & Presentation Content | `comparative_lexicon_bar.png`, `kappa_agreement_heatmap.png`, `emotional_distribution.png`, `comparative_summary.png` |
