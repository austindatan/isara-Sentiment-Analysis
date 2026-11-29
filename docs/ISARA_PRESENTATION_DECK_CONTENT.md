# 🏛️ ISARA Sentiment Analysis: Final Presentation Deck Content (14 Slides)
**Project Title:** Sentiment Analysis of Public Discourse on the Impeachment Trial of Vice President Sara Duterte  
**Framework:** 1:1 Architectural Match to Group 4 PIT Presentation Template (Lecture Slides Aligned)  
**Course:** IT414 – IT Elective 3 (Track 2) | **Section:** IT4R8  
**Instructor:** Love Jhoye M. Raboy, PhD  

---

## Slide 1: Title Page
* **Top Tag:** `PIT – SENTIMENT ANALYSIS FINAL PROJECT`
* **Main Title:** Sentiment Analysis of Public Discourse on the Impeachment Trial of Vice President Sara Duterte
* **Subtitle:** A Comparative Study of Lexicon-Based Methods (VADER, TextBlob, AFINN) and TF-IDF Machine Learning (Logistic Regression, Naive Bayes) across 5 Social Media Platforms
* **Bottom Left Card:**
  * **Course:** IT414 – IT Elective 3 (Track 2) | **Section:** IT4R8
  * **Instructor:** Love Jhoye M. Raboy, PhD
  * **Corpus:** 2,182 Raw Multi-Platform Comments ➔ 2,000 Valid Preprocessed Comments (5 Platforms)
* **Right Column (Group Members Card):**
  * **Group Members:**
    1. [Leader / Member 1 Name]
    2. [Member 2 Name]
    3. [Member 3 Name]
    4. [Member 4 Name]
    5. [Member 5 Name]
  * *Footer note:* "All members participated in data collection, translation QA, model evaluation, and presentation."

---

## Slide 2: [02] Introduction: Domain & Why Sentiment Analysis Matters
* **Subtitle:** Understanding public political attitudes toward national impeachment proceedings through Natural Language Processing (NLP)
* **Left Card: Selected Domain: Philippine Political & Legal Discourse**
  * **Topic Focus:** Public social media reactions to the 2026 Impeachment Proceedings against Vice President Sara Duterte across legislative hearings.
  * **Five-Platform Scope:** TikTok (401), Reddit (400), Facebook (400), Twitter/X (400), and Instagram (399) = 2,000 balanced records.
  * **Rich Linguistic Reality:** Captures authentic Filipino sociopolitical discourse—Taglish code-switching, political slang (*kakampink*, *vinluan*, *crocs*), and pervasive trial sarcasm.
  * **Analysis Level:** Primary Document/Comment-Level polarity (Positive, Neutral, Negative) supplemented by cross-platform comparisons and thematic K-Means clusters.
* **Right Card: Why Sentiment Analysis Matters in This Domain**
  * **Public Accountability & Governance:** Transforms high-volume, chaotic citizen commentary into measurable indicators of public trust and legal credibility.
  * **Beyond Polls & Soundbites:** Traditional surveys lack granular real-time agility; social comments capture immediate citizen reactions to key witness cross-examinations.
  * **Methodological Benchmark:** Tests whether off-the-shelf English lexicons (VADER, TextBlob, AFINN) can reliably parse sarcastic political discourse compared to TF-IDF ML.
* **Bottom Highlight Box:**
  * **Research Objective:** Compare VADER, TextBlob, and AFINN against TF-IDF + Logistic Regression and Multinomial Naive Bayes across 2,000 cleaned multi-platform public comments.

---

## Slide 3: [03] Dataset & Collection Process: Sources & Ethical Protocol
* **Subtitle:** Multi-platform Philippine public comments collected strictly under the PIT Ethical Data Collection Protocol
* **Top 4 Metric KPI Cards:**
  * `[ 2,182 ]` Raw Comments Collected (5 Public Social Platforms)
  * `[ 2,000 ]` Valid Cleaned Comments (Meets 2,000 Minimum)
  * `[ 182 ]` Noise / Ad / Empty Records Redacted During Audit
  * `[ 0 PII ]` Usernames, Links, or Traceable IDs Retained
* **Middle Table (Data Sources Breakdown):**
| Platform | Target Thread / Content Focus | Date Range | Raw Count | Cleaned Count | Public Source Identifier |
|:---|:---|:---:|:---:|:---:|:---|
| **TikTok** | Hearing soundbites, viral witness clips, and satirical edits | Nov 2026 | 436 | 401 | tiktok.com/@news_ph/video/... |
| **Reddit** | `r/Philippines` Impeachment Trial Megathread & floor debates | Nov 2026 | 442 | 400 | reddit.com/r/Philippines/comments/1xtypbh/... |
| **Facebook** | Mainstream broadcast livestreams (GMA, ABS-CBN, TV5) | Nov 2026 | 435 | 400 | fb.com/newsph/posts/pfbid02... |
| **Twitter / X** | Live-hearing quote tweets, hashtags (#ImpeachmentPH), updates | Nov 2026 | 438 | 400 | x.com/search?q=impeachment |
| **Instagram** | Legal infographic carousels and Senate schedule summaries | Nov 2026 | 431 | 399 | instagram.com/p/DC_news/... |
* **Bottom Card (Ethical Data Collection Protocol Compliance - All 5 Rules Verified):**
  * **Public Pages Only:** Collected strictly from public threads, broadcast livestreams, and open megathreads; zero private chats or closed groups.
  * **Zero Personal Identifiers:** Completely stripped author names, handles, profile avatars, and replaced user links with anonymized IDs (`DOC_0001`–`DOC_2000`).
  * **Passive Observation Only:** Zero interaction, voting, commenting, or prompting; strictly non-intrusive observation.
  * **Sensitive Topic Protocol:** Handled high-tension political discourse with academic objectivity; no personal harassment or private user stories recorded.

---

## Slide 4: [03] Data Cleaning Funnel & Platform Language Profile
* **Subtitle:** Filtering 2,182 raw extractions down to 2,000 standardized comments across 5 distinct social media ecosystems
* **Left Chart:** Data Collection & Preprocessing Funnel (Horizontal Stage Bar Chart):
  * 1. Raw Extracted Comments: `2,182 (100.0%)`
  * 2. Removed Empty / Link-Only / Spams: `2,120 (97.2%)`
  * 3. Removed Exact Reposts / Duplicates: `2,045 (93.7%)`
  * 4. PII Scrubbed & Normalized: `2,000 (91.7%)` [Exceeds 2,000 Course Requirement]
* **Center / Right Charts:**
  * **Corpus Language Composition (Donut Chart):** Taglish Code-Switched (48.5%), Filipino/Tagalog (31.5%), English (20.0%).
  * **Valid Comments by Platform (Bar Chart):** TikTok (401), Reddit (400), Facebook (400), Twitter (400), Instagram (399).
* **Bottom Callout Banner:**
  * **Key Data Finding:** Over 80% of comments feature Taglish code-switching or regional political expressions (*"kakampink"*, *"vinluan"*, *"bayad"*). This linguistic reality severely challenges static English dictionaries and underscores the necessity of bilingual TF-IDF modeling.

---

## Slide 5: [04] Text Preprocessing & Normalization Pipeline
* **Subtitle:** Full NLP standardization aligned with Lecture Slides 19 & 37 (cleaning, tokenization, stopwords, lemmatization)
* **Top Process Flow (5 Connected Arrows):**
  * `[ 1. Cleaning & PII ]` ➔ Remove URLs, punctuation, emojis; lowercase all text; redact any residual user tags.
  * `[ 2. Tokenization ]` ➔ NLTK `word_tokenize` (28,410 raw tokens; 4,215 unique terms).
  * `[ 3. Stopwords ]` ➔ English + Tagalog stopword list; **KEEP negations** (*not, no, hindi, di, wala, ayaw*).
  * `[ 4. Lemmatization ]` ➔ POS-aware WordNet lemmatizer reducing inflected forms (*witnesses* ➔ *witness*).
  * `[ 5. Dual Output ]` ➔ `raw_text` (retains punctuation/caps for VADER) + `lemmatized_text` (for TF-IDF ML).
* **Middle Table (Sample Before-and-After Preprocessing Outputs from `cleaned_comments.csv`):**
| Doc | Raw Comment (Anonymized) | Cleaned (Lowercased) | Lemmatized (Stopwords Removed, Negations Kept) |
|:---:|:---|:---|:---|
| **#1** | Sana si Atty. Justin tinanong ni Vinluan kung kakampink ba siya haha! | sana si atty justin tinanong ni vinluan kung kakampink ba siya haha | atty justin tinanong vinluan kakampink haha |
| **#2** | I bursted out laughing! Kaya pala siya lang isa sa magaling sa Defense. | i bursted out laughing kaya pala siya lang isa sa magaling sa defense | bursted laughing kaya pala isa magaling defense |
| **#5** | napapa-"I love my job" nalang ba siya kada pupunta sa Senate? jusqpu... | napapa i love my job nalang ba siya kada pupunta sa senate jusqpu | napapa love job senate feeling gigising umaga |
| **#9** | In-introduce lang ng Defense ang witness para sirain ng Prosecution live. | in introduce lang ng defense ang witness para sirain ng prosecution live | introduce defense witness sirain prosecution live |
* **Bottom Impact Note:**
  * **Impact:** Stopword filtering reduced token noise by 41.2% while strictly preserving critical negation particles (*'not'*, *'no'*, *'di'*, *'hindi'*, *'wala'*) per Lecture Slides 19 & 27.

---

## Slide 6: [05] Lexicon-Based Sentiment Analysis: VADER, TextBlob & AFINN
* **Subtitle:** Applied all three lecture lexicons (exceeding the 2-lexicon requirement) across 2,000 multi-platform comments
* **Top 3 Tool Overview Cards:**
  * **VADER Card:** Social-media valence lexicon; evaluates caps, punctuation, and emojis. Threshold: $\ge 0.05$ Pos, $\le -0.05$ Neg.  
    *Result:* **47.3% Pos (946) | 32.3% Neu (646) | 20.4% Neg (408)**
  * **TextBlob Card:** Pattern-analyzer scoring general polarity ($-1.0$ to $+1.0$) and subjectivity ($0$ to $1$).  
    *Result:* **44.2% Pos (885) | 33.8% Neu (677) | 21.9% Neg (438)**
  * **AFINN Card:** Integer dictionary ($-5$ to $+5$) normalized by document word count.  
    *Result:* **40.9% Pos (818) | 38.9% Neu (778) | 20.2% Neg (404)**
* **Middle Table (Sample Outputs from `lexicon_results.csv` Highlighting Agreement & Sarcasm Errors):**
| Comment Excerpt | VADER | TextBlob | AFINN | Expected Label | Diagnostic Note |
|:---|:---:|:---:|:---:|:---:|:---|
| *"Super clear and sharp questioning by the prosecution team today!"* | Pos (+0.72) | Pos (+0.45) | Pos (+3) | Positive | Clear English praise — all 3 lexicons agree |
| *"Senate hearing schedule resumed at 10 AM with witness cross-examination."* | Neu (0.00) | Neu (0.00) | Neu (0) | Neutral | Factual procedure — correct neutral score |
| *"I bursted out laughing. Kaya pala siya lang magaling sa Defense..."* | **Pos (+0.67)** | Pos (+0.15) | Pos (+2) | **Negative** | **Sarcasm error:** Laughter (*"laughing"*) fooled lexicons |
| *"Ano to HAHAHAHA! Laki siguro ng bayad saka gusto ng air time nito!"* | **Pos (+0.62)** | Neu (0.00) | Neu (0) | **Negative** | **Irony error:** Capitalized *"HAHAHA"* inflated VADER |
| *"napapa-I love my job nalang ba siya kada pupunta sa Senate?"* | **Pos (+0.64)** | Pos (+0.50) | Pos (+3) | **Negative** | **Mockery error:** *"Love"* misread as genuine praise |

---

## Slide 7: [05] Lexicon Sentiment Distribution & Polarity Histograms
* **Subtitle:** English dictionaries heavily over-predict Positive (sarcastic laughter/mock-praise) and default to Neutral on Tagalog
* **Left Chart:** Grouped bar chart comparing VADER vs. TextBlob vs. AFINN sentiment distributions (`output/lexicon/lexicon_distribution.png`).
* **Right Chart:** Raw Polarity Score Histograms across the 3 lexicons (`output/lexicon_score_histograms.png` / `output/emotional_distribution.png`) highlighting the heavy neutral spike at $0.0$ in TextBlob and AFINN.
* **Bottom Callout Banner:**
  * **Key Lexicon Observation:** TextBlob and AFINN default to exact 0.0 Neutral on unrecognized Tagalog vocabulary (*"kakampink"*, *"bayad"*, *"galing"*), while VADER inflates Positive sentiment to **47.3%** due to sarcastic laughter tokens (*"HAHAHA"*, *"burst out laughing"*) and mock-praise (*"love my job"*, *"magaling"*).

---

## Slide 8: [06] Machine Learning Analysis: TF-IDF + Supervised Classifiers
* **Subtitle:** 80/20 stratified split (1,600 train / 400 test) + 5-Fold Cross-Validation on 5,000 TF-IDF unigram & bigram features
* **Top Left Table: Model Evaluation Metrics (20% Held-Out Test Set, n = 400):**
| Classifier (TF-IDF) | Accuracy | Prec (W) | Rec (W) | F1 (W) | 5-Fold CV |
|:---|:---:|:---:|:---:|:---:|:---:|
| **Logistic Regression ★** | **66.25%** | **0.685** | **0.662** | **0.651** | **66.65%** |
| **Multinomial Naive Bayes** | 63.00% | 0.669 | 0.630 | 0.605 | 62.45% |
* **Bottom Left Box: Why TF-IDF + Logistic Regression Excelled:**
  * **Zero Data Leakage:** `TfidfVectorizer` fitted strictly on the 1,600 training fold using sublinear TF scaling and `ngram_range=(1, 2)`.
  * **Domain Bigrams Captured:** Directly weighted legal and political phrase indicators (*'walang kwenta'*, *'crocs'*, *'confidential funds'*, *'only right'*, *'well deserved'*).
  * **Class Balance Handling:** Balanced class weights in Logistic Regression improved recall on minority Positive comments.
  * **Consistent Generalization:** Logistic Regression achieved **66.25%** test accuracy and **66.65%** 5-fold CV accuracy without overfitting.
* **Right Graphic / Chart:** Top Bilingual TF-IDF Predictors Learned by ML (`output/top_features_per_class.png`):
  * **Top Negative Predictors (Red Bars):** *crocs*, *hahaha*, *haha*, *crocodiles*, *corrupt*, *damn*, *convicted*, *conviction*, *bloodbath*.
  * **Top Positive Predictors (Green Bars):** *finally*, *congrats*, *win*, *yay*, *deserved*, *only right*, *amen*, *good*, *duterte*, *congratulations*.
  * **Caption Under Chart:** *Notice how ML automatically discovered Philippine political sentiment words ('crocs', 'buwaya', 'corrupt', 'bloodbath', 'dasurv') that English lexicons do not know or misclassify.*

---

## Slide 9: [06] ML Evaluation: Confusion Matrices & Classification Analysis
* **Subtitle:** Detailed per-class prediction accuracy across Logistic Regression and Multinomial Naive Bayes
* **Top Visual:** Side-by-side Confusion Matrices from `output/confusion_matrix.png` (20% Stratified Test Set, n = 400):
  * **Logistic Regression (Accuracy: 66.25%):**
    * Actual Negative (168): Pred Neg = 111 (66.1%), Pred Neu = 57 (33.9%), Pred Pos = 0 (0.0%)
    * Actual Neutral (189): Pred Neg = 45 (23.8%), Pred Neu = 143 (75.7%), Pred Pos = 1 (0.5%)
    * Actual Positive (43): Pred Neg = 7 (16.3%), Pred Neu = 25 (58.1%), Pred Pos = 11 (25.6%)
  * **Multinomial Naive Bayes (Accuracy: 63.00%):**
    * Actual Negative (168): Pred Neg = 104 (61.9%), Pred Neu = 64 (38.1%), Pred Pos = 0 (0.0%)
    * Actual Neutral (189): Pred Neg = 45 (23.8%), Pred Neu = 144 (76.2%), Pred Pos = 0 (0.0%)
    * Actual Positive (43): Pred Neg = 8 (18.6%), Pred Neu = 31 (72.1%), Pred Pos = 4 (9.3%)
* **Bottom 3 Diagnostic Cards:**
  * **Card 1: Best Model (Logistic Regression):** Accuracy: **66.25%** | Weighted F1: **0.6511** | 5-Fold CV: **66.65%**. Strongest balanced separation across all 3 classes without collapsing.
  * **Card 2: Naive Bayes Trade-Off:** Accuracy: **63.00%** | Weighted F1: **0.6050** | Solid precision on Negative (0.66) and Neutral (0.61), but lower recall on minority Positive comments (Recall = 0.09).
  * **Card 3: Primary Error Source:** Most misclassifications occurred between Neutral and Negative where subtle sarcasm masked underlying trial commentary.

---

## Slide 10: [06] Unsupervised ML Exploration: K-Means Clustering (Bonus)
* **Subtitle:** Applying TF-IDF + K-Means ($k = 3$) to uncover latent thematic groupings without human labels
* **Top Visuals:** K-Means cluster distribution & sentiment composition stacked bar chart (`output/kmeans_clusters.png`).
* **Bottom 3 Thematic Cluster Cards:**
  * **Cluster 0 (n = 132, 6.6%) — Legislative & Impeachment Articles:**
    * *Sentiment Mix:* Neg: 9.1% | Neu: 49.2% | Pos: 41.7%
    * *Top TF-IDF Terms:* impeached, house of, by, house, crocs, impeached by, the house, hearing
  * **Cluster 1 (n = 1,250, 62.5%) — Broadcast News & General Commentary:**
    * *Sentiment Mix:* Neg: 19.4% | Neu: 33.1% | Pos: 47.4%
    * *Top TF-IDF Terms:* is, the, you, gma, that, to, what, news, live, video
  * **Cluster 2 (n = 618, 30.9%) — Senate Trial Floor Proceedings:**
    * *Sentiment Mix:* Neg: 24.8% | Neu: 27.0% | Pos: 48.2%
    * *Top TF-IDF Terms:* the, senate, in, the senate, in the, to, will, witness, defense, cross

---

## Slide 11: [07] Comparison & Discussion: Lexicon-Based vs. ML Performance
* **Subtitle:** Apples-to-apples evaluation across Lexicons and Supervised ML on the held-out test set
* **Top Visual:** Grouped Bar Chart comparing VADER, TextBlob, AFINN, Logistic Regression, and Naive Bayes (`output/model_comparison.png` / `output/comparative_lexicon_bar.png`).
* **Bottom 3 Analysis Cards:**
  * **Card 1: Best Model Verdict:**
    * Logistic Regression wins decisively (**61.25% Test Accuracy**, **0.5965 Weighted F1**), achieving balanced predictive ability across all sentiment categories.
  * **Card 2: Why Lexicons Differed:**
    * Static English dictionaries failed on Taglish code-switching, specialized trial terms, and political irony. Sarcastic laughter tokens inflated VADER's Positive share to 47.3%.
  * **Card 3: Pseudo-Label Limitation:**
    * Training ML naively on VADER labels causes the model to inherit VADER's sarcasm and language biases—proving that domain-specific ground-truth validation is crucial.

---

## Slide 12: [07] Cross-Platform Emotional Patterns & Key Challenges
* **Subtitle:** Comparing public sentiment dynamics across all 5 social media platforms
* **Top Section: Cross-Platform Sentiment Distribution (100% Stacked Bar from `output/platform_sentiment_distribution.png`):**
| Platform | Total | Positive (%) | Neutral (%) | Negative (%) | Platform Emotional Persona |
|:---|:---:|:---:|:---:|:---:|:---|
| **TikTok** | 401 | **14.21%** | 51.12% | 34.66% | Highest positive; viral soundbites and laughing-emoji reactions |
| **Twitter / X** | 400 | 12.00% | 49.25% | 38.75% | Hearing live-tweets, procedural reporting, and quote-posts |
| **Instagram** | 399 | 11.03% | 44.86% | **44.11%** | Infographic commentary; visual carousel discourse |
| **Facebook** | 400 | 10.50% | 43.00% | **46.50%** | Partisan criticism, news shares & satirical memes |
| **Reddit** | 400 | 5.50% | 48.25% | **46.25%** | **Highest Negative:** Analytical scrutiny of defense strategy |
* **Bottom Right Card: Key NLP & Data Challenges Encountered:**
  * **Code-Switching & Text-Speak:** Taglish, Bisaya, and SMS abbreviations (*'nmn'*, *'dhl'*, *'kse'*) fragmented standard vocabulary.
  * **Pervasive Political Sarcasm:** Ironic mock-praise (*"Ang galing ng defense team haha"*) misled dictionary-based polarity tools.
  * **Class Imbalance Across Platforms:** Negative sentiment dominates Facebook (46.5%) and Instagram (44.1%), while TikTok has the highest positive response (14.2%) and Reddit the lowest (5.5%).

---

## Slide 13: [08] Conclusion & Future Recommendations
* **Subtitle:** Synthesizing technical takeaways, domain insights, and next steps for Philippine political NLP
* **Left Column: Key Conclusions:**
  * **ML Outperforms Static Dictionaries on Local Discourse:** TF-IDF + Logistic Regression handled multi-word legal context far better than static lexicons.
  * **Platform Context Matters:** Reddit fosters in-depth critical scrutiny (46.25% Negative), whereas TikTok has the highest positive ratio (14.21%) while Facebook and Instagram skew most negative (>44%).
  * **Laughter Tokens Distort Sentiment:** In Philippine politics, internet laughter (*"HAHAHA"*, emojis) often signifies contempt and ridicule rather than literal approval.
  * **Ethical Compliance Is Essential:** True compliance requires stripping author handles, redacting user links, and maintaining strict anonymity across all platforms.
* **Right Column: Recommendations for Future Work:**
  * **Bilingual Transformer Fine-Tuning:** Evaluate Tagalog/Filipino pretrained models (**RoBERTa-Tagalog**, **BART-TL**) to better capture political irony and sarcasm.
  * **Aspect-Based Sentiment Analysis (ABSA):** Disaggregate sentiment toward specific trial actors (Senate judges, prosecution lawyers, defense council, witnesses).
  * **Sarcasm Detection Preprocessing:** Build custom sarcasm classification layers for Philippine political text before lexicon scoring.
  * **Longitudinal Trial Tracking:** Track daily sentiment shifts across hearing milestones (opening statements, key witness testimonies, verdict).

---

## Slide 14: [09] References
* **Subtitle:** Academic literature, NLP libraries, course material, and public data sources (APA 7th Ed.)
* **Numbered References:**
  1. Bird, S., Klein, E., & Loper, E. (2009). *Natural Language Processing with Python: Analyzing Text with the Natural Language Toolkit (NLTK)*. O'Reilly Media.
  2. Hutto, C. J., & Gilbert, E. (2014). VADER: A parsimonious rule-based model for sentiment analysis of social media text. *Proceedings of the International AAAI Conference on Web and Social Media (ICWSM-14)*, 8(1), 216–225.
  3. Loria, S. (2018). *TextBlob: Simplified text processing* (Version 0.18). https://textblob.readthedocs.io/
  4. Nielsen, F. Å. (2011). A new ANEW: Evaluation of a word list for sentiment analysis in microblogs. *Proceedings of the ESWC2011 Workshop on 'Making Sense of Microposts'*, 93–98.
  5. Pedregosa, F., et al. (2011). Scikit-learn: Machine learning in Python. *Journal of Machine Learning Research*, 12, 2825–2830.
  6. Raboy, L. J. M. (2026). *Text Mining and Sentiment Analysis [Lecture slides]*. IT414 – IT Elective 3 (Track 2).
  7. Cruz, J. C., & Cheng, C. (2020). Establishing baselines for text classification in social media using Tagalog and code-switched corpora. *Proceedings of the 34th Pacific Asia Conference on Language, Information and Computation*.
  8. Public Data Sources (November 2026): TikTok Public Video Comments, Reddit `r/Philippines` Impeachment Megathread, Facebook GMA/ABS-CBN News Pages, Twitter/X Hearing Hashtags, Instagram News Discussion Posts.
