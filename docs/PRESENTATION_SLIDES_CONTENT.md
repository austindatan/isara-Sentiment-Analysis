# 📊 Presentation Content: Sentiment Analysis Project (Task 6)
**Domain:** Public Sentiment on the Impeachment Trial of VP Sara Duterte Across 5 Social Media Platforms  
**Course:** IT414 – IT Elective 3 (Track 2) | **Section:** IT4R8

---

## Slide 1: Title Page
* **Slide Title:** Natural Language Processing & Cross-Platform Sentiment Analysis on Philippine Political Discourse: The VP Sara Duterte Impeachment Trial
* **Subtitle:** Comparative Evaluation of Lexicon-Based and Supervised Machine Learning Approaches across 5 Social Media Platforms
* **Metadata Fields:**
  * **Course:** IT414 – IT Elective 3 (Track 2)
  * **Section:** IT4R8
  * **Instructor:** [Instructor Name]
  * **Group Members:** [Insert Group Member Names & Student IDs]
  * **Date:** November 2026

> **Speaker Notes:**  
> "Good day, everyone. Today, our group presents our sentiment analysis class project focusing on public reactions to one of the most significant recent national events: the impeachment trial of Vice President Sara Duterte. We evaluated 2,000 social media comments collected across five major platforms—TikTok, Reddit, Facebook, Twitter/X, and Instagram—using both lexicon-based dictionaries and supervised machine learning models."

---

## Slide 2: Introduction & Domain Relevance
* **Slide Title:** Introduction & Problem Significance
* **Key Bullet Points:**
  * **The Political Domain:** High-profile impeachment trials generate intense online civic debate, viral soundbites, and polarized public opinion across Philippine digital communities.
  * **Multi-Platform Analysis (5 Platforms):** Public discourse varies widely across social spaces—from meme-heavy short video commentary (TikTok) to long-form legal debate (Reddit) and public broadcast sharing (Facebook/Twitter).
  * **Why Sentiment Analysis Matters:**
    * Quantifies citizen trust, procedural credibility, and reaction to trial developments without manual surveying.
    * Compares how different platform demographics and algorithms shape the tone of sociopolitical discussion.
    * Highlights the challenges of automated NLP when parsing Taglish code-switching, satirical commentary, and legal vocabulary.
* **Suggested Visual:** Logos/icons of the 5 social media platforms (TikTok, Reddit, Facebook, Twitter/X, Instagram) flanking an impeachment trial gavel or Senate seal.

---

## Slide 3: Dataset & Multi-Platform Collection Process
* **Slide Title:** Dataset & Ethical Collection Across 5 Platforms
* **Key Bullet Points:**
  * **Total Volume:** **2,000 unique comments** evenly distributed across 5 major social networks:
    * 📱 **TikTok:** 401 comments (20.0%) – Viral clips, hearing reactions, short soundbites
    * 🧵 **Reddit (`r/Philippines`):** 400 comments (20.0%) – Megathread long-form debate, legal analysis
    * 👥 **Facebook:** 400 comments (20.0%) – Mainstream news page comments, public broadcast shares
    * 🐦 **Twitter / X:** 400 comments (20.0%) – Real-time hearing live-tweets, hashtags, political quotes
    * 📸 **Instagram:** 399 comments (20.0%) – Infographic comments, carousel discussion threads
  * **Strict Ethical & Privacy Safeguards:**
    * **Zero Personal Identifiers:** Purged all usernames, handles, and profile links.
    * **Anonymized Deliverable:** Stored strictly as comment text, publication timestamp, and platform tag (`output/raw_comments.csv`).
    * **Academic Scope:** Non-commercial educational study strictly utilizing public social media forums.
* **Suggested Visual:** Pie chart or horizontal bar chart showing the equal 20% distribution (400 per platform) + Collection timeline chart (`output/comments_per_date.png`).

---

## Slide 4: Cross-Platform Sentiment Breakdown (NEW SLIDE)
* **Slide Title:** Sentiment Comparison Across 5 Platforms
* **Comparative Metric Table (Ground Truth Labels):**

| Platform | Total Comments | Positive (%) | Neutral (%) | Negative (%) | Key Platform Behavior |
|:---|:---:|:---:|:---:|:---:|:---|
| **TikTok** | 401 | **57 (14.21%)** | 205 (51.12%) | 139 (34.66%) | Highest positive ratio; viral soundbites and laughing-emoji reactions |
| **Twitter / X** | 400 | 48 (12.00%) | 197 (49.25%) | 155 (38.75%) | Hearing live-tweets, procedural reporting, and quote-posts |
| **Instagram** | 399 | 44 (11.03%) | 179 (44.86%) | **176 (44.11%)** | Infographic commentary; visual carousel discourse |
| **Facebook** | 400 | 42 (10.50%) | 172 (43.00%) | **186 (46.50%)** | Partisan criticism, news shares & satirical memes |
| **Reddit** | 400 | 22 (5.50%) | 193 (48.25%) | **185 (46.25%)** | **Highest Negative:** Analytical scrutiny of defense strategy |

* **Key Takeaway:**
  * **Reddit** produced the lowest positive rate (5.50%) and highest negative sentiment (46.25%), reflecting its analytical, text-heavy discourse style.
  * **Neutral dominates every platform** (43–51%), reflecting the ambiguous political language in Taglish comments. TikTok led positive responses (14.21%).
* **Suggested Visual:** Grouped bar chart from `output/platform_sentiment_distribution.png` showing Ground Truth sentiment percentages per platform.

> **Speaker Notes:**  
> "This slide presents our cross-platform breakdown based on our Ground Truth labels. Neutral dominates every platform — this reflects the difficulty of Taglish political language. Reddit had the lowest positive score at just 5.5%, while TikTok led with 14.2% positive. Facebook and Instagram both exceeded 44% negative, driven by critical reactions to the trial proceedings."

---

## Slide 5: Text Preprocessing Pipeline
* **Slide Title:** Text Preprocessing Pipeline
* **Key Bullet Points:**
  * **1. Regex Text Cleaning:** Stripped URLs (`http\S+`), non-alphabetical punctuation and symbols, and normalized case to lowercase.
  * **2. Tokenization:** Segmented unstructured comments into lists of discrete word tokens using NLTK’s `word_tokenize`.
  * **3. Stopword Removal:** Removed non-informative English filler words (*the, is, at, which, for*) using NLTK stopwords.
  * **4. Lemmatization:** Applied `WordNetLemmatizer` to reduce inflections to root dictionary lemmas (*lawyers* ➔ *lawyer*, *witnesses* ➔ *witness*).
  * **Deliverable:** `output/cleaned_comments.csv` (2,000 normalized comments ready for vectorization).
* **Suggested Visual:** 4-stage pipeline diagram + Word frequency plot from `output/top_words.png`.

---

## Slide 6: Lexicon-Based Sentiment Analysis
* **Slide Title:** Lexicon Analysis: VADER, TextBlob & AFINN
* **Key Bullet Points:**
  * **Tools Evaluated:**
    * **VADER:** Social media rule-based engine (evaluates punctuation, capitalization, emoticons).
    * **TextBlob:** Pattern-analyzer polarity score in $[-1.0, +1.0]$.
    * **AFINN:** Word-matching lexicon assigning integer valences $[-5, +5]$.
  * **Overall Classification Distribution (Full 2,000 Comments):**
    * **VADER:** **Positive: 47.3% (946)** | **Neutral: 32.3% (646)** | **Negative: 20.4% (408)**
    * **TextBlob:** Positive: 44.2% (885) | Neutral: 33.8% (677) | Negative: 21.9% (438)
    * **AFINN:** Positive: 40.9% (818) | Neutral: 38.9% (778) | Negative: 20.2% (404)
  * **Key Lexicon Phenomenon:** High positive proportion (~41–47%) was caused by lexicons interpreting internet laughter (*"hahaha"*, *"burst out laughing"*) and mock-praise as literal happiness.
* **Suggested Visual:** Grouped bar chart comparing the three tools (`output/lexicon_distribution.png` or `output/lexicon_pie_charts.png`).

---

## Slide 7: Machine Learning Feature Extraction & Setup
* **Slide Title:** ML Methodology: TF-IDF & Classifiers
* **Key Bullet Points:**
  * **Target Classes:** Positive, Neutral, Negative (bootstrapped from VADER compound polarity).
  * **Data Partitioning:** 80% Training (1,600 comments) / 20% Held-Out Testing (400 comments), **Stratified** to maintain class proportions.
  * **TF-IDF Feature Extraction:**
    * **N-Gram Range:** `(1, 2)` unigrams and bigrams to capture legal phrases (*"the senate"*, *"impeached by"*).
    * **Sublinear TF Scaling:** Scaled word frequencies logarithmically ($1 + \log(\text{tf})$) to dampen repetitive tokens.
    * **Vocabulary Size:** 3,599 features fitted strictly on training data (zero data leakage).
  * **Models Trained:** **Logistic Regression** ($C=1.0$) vs. **Multinomial Naive Bayes** ($\alpha=1.0$).

---

## Slide 8: Machine Learning Analysis: TF-IDF + Supervised Classifiers
* **Slide Title:** Machine Learning Analysis: TF-IDF + Supervised Classifiers
* **Subtitle:** 80/20 stratified split (1,600 train / 400 test) + 5-Fold Cross-Validation on 5,000 TF-IDF unigram & bigram features
* **Left Table: Model Evaluation Metrics (20% Held-Out Test Set, n = 400):**

| Classifier (TF-IDF) | Accuracy | Prec (W) | Rec (W) | F1 (W) | 5-Fold CV |
|:---|:---:|:---:|:---:|:---:|:---:|
| **Logistic Regression ★** | **66.25%** | **0.685** | **0.662** | **0.651** | **66.65%** |
| **Multinomial Naive Bayes** | 63.00% | 0.669 | 0.630 | 0.605 | 62.45% |

* **Bullet Points Under Table (Why TF-IDF + Logistic Regression Excelled):**
  * **Zero Data Leakage:** `TfidfVectorizer` fitted strictly on training fold using sublinear TF scaling and `ngram_range=(1, 2)`.
  * **Domain Bigrams Learned:** Directly weights domain-specific political phrases (*'walang kwenta'*, *'crocs'*, *'confidential funds'*, *'only right'*, *'well deserved'*).
  * **Class Balance Handling:** Balanced class weights in Logistic Regression improved recall on minority Positive comments.
  * **Consistent Generalization:** Logistic Regression achieved **66.25%** test accuracy and **66.65%** 5-fold CV accuracy without overfitting.

* **Right Side Visual:** Top Bilingual TF-IDF Predictors Learned by ML (`output/top_features_per_class.png`)
  * Displays side-by-side horizontal bars: **Top Negative TF-IDF Predictors** (*'crocs'*, *'hahaha'*, *'crocodiles'*, *'corrupt'*, *'conviction'*, *'bloodbath'*) vs. **Top Positive TF-IDF Predictors** (*'finally'*, *'congrats'*, *'win'*, *'deserved'*, *'only right'*, *'amen'*).
  * **Caption/Note Under Chart:** *Notice how ML automatically discovered Philippine political sentiment words ('crocs', 'buwaya', 'corrupt', 'bloodbath', 'dasurv') that English lexicons do not know or misclassify.*

---

## Slide 9: Confusion Matrix & Model Diagnostics
* **Slide Title:** Confusion Matrix & Error Analysis
* **Key Bullet Points:**
  * **Logistic Regression Diagnostics (Accuracy: 66.25%):**
    * Balanced predictive performance across classes without collapsing:
      * **Negative:** Precision = 0.68, Recall = 0.66, F1 = 0.67
      * **Neutral:** Precision = 0.64, Recall = 0.76, F1 = 0.69
      * **Positive:** Precision = 0.92, Recall = 0.26, F1 = 0.40
  * **Multinomial Naive Bayes Diagnostics (Accuracy: 63.00%):**
    * Strong on Negative (F1 = 0.64) and Neutral (F1 = 0.67), but lower recall on minority Positive comments (Recall = 0.09) due to independence assumptions.
* **Suggested Visual:** Confusion matrix side-by-side heatmaps from `output/confusion_matrix.png`.

---

## Slide 10: Comparison & Critical Discussion
* **Slide Title:** Comparative Discussion: Lexicons vs. Machine Learning
* **1. Why Did Lexicons Fail on Public Discourse (37%–44% Accuracy)?**
  * **Context Blindness:** Lexicons score words in isolation; ML uses TF-IDF n-grams to capture phrases (*"impeached by"*, *"confidential funds"*).
  * **Sarcasm Misclassification:** Netizens combined internet laughter (*"HAHAHA"*, *"burst out laughing"*) and mock-praise (*"napapa-I love my job nalang ba siya kada pupunta sa Senate?"*) which tricked lexicons into scoring negative comments as Positive.
* **2. Ground Truth Emotional Patterns in the Domain:**
  * **47.3% Neutral, 42.0% Negative, 10.7% Positive.**
  * High negativity reflects public cynicism towards government institutions, political dynasty conflicts, and alleged misuse of public funds.
* **3. Cross-Platform Dynamics:**
  * Reddit had the lowest positive rate (5.5%) and highest negative sentiment (46.25%); TikTok led positive responses (14.21%), while Neutral dominated all platforms (43–51%).
* **Suggested Visual:** Comparative benchmark bar chart from `output/comparative_summary.png`.

---

## Slide 11: Conclusion & Recommendations
* **Slide Title:** Conclusion & Future Work
* **Key Bullet Points:**
  * **Core Takeaways:**
    * Supervised **Logistic Regression with TF-IDF n-grams** proved the most reliable model for classifying domain discourse.
    * Social platform context matters: Reddit (46.25% Negative, 5.5% Positive) fosters in-depth critical scrutiny, while TikTok led positive responses (14.21%) and Neutral dominates every platform (43–51%).
    * Generic English lexicons (VADER, TextBlob, AFINN) suffer substantial distortion when applied to satirical Philippine political discussions.
  * **Recommendations for Future Work:**
    * Incorporate pre-trained bilingual transformer models (e.g., **RoBERTa-Tagalog**, **BART-TL**) to capture deep contextual nuance.
    * Develop dedicated sarcasm-detection preprocessing modules for Philippine sociopolitical datasets.
    * Annotate a human ground-truth bilingual benchmark to eliminate pseudo-label dependency.

---

## Slide 12: References
* **Slide Title:** References
* **Academic References:**
  1. **Hutto, C. J., & Gilbert, E. (2014).** VADER: A parsimonious rule-based model for sentiment analysis of social media text. *ICWSM-14*.
  2. **Loria, S. (2018).** *TextBlob: Simplified text processing*. Secondary TextBlob Documentation.
  3. **Nielsen, F. Å. (2011).** A new ANEW: Evaluation of a word list for sentiment analysis in microblogs. *Proceedings of the ESWC2011 Workshop on 'Making Sense of Microposts'*.
  4. **Pedregosa, F., et al. (2011).** Scikit-learn: Machine learning in Python. *Journal of Machine Learning Research*.
  5. **Bird, S., Klein, E., & Loper, E. (2009).** *Natural Language Processing with Python*. O'Reilly Media.
  6. **Cruz, J. C., & Cheng, C. (2020).** Establishing baselines for text classification in social media using Tagalog and code-switched corpora. *PACLIC 34*.
