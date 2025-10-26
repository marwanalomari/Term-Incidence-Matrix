# 🧮 Term Incidence Matrix – Single Document & Five Terms

> A simple Perl script that generates a **Term Incidence Matrix (TIM)** for a single document and five user-defined terms.

---

## 📘 Overview
This script allows users to input a document and five terms.  
It then constructs a **binary matrix** (0s and 1s) showing whether each term appears in the given document.

---

## ⚙️ How It Works
1. The script prompts the user to enter:
   - The text (document)
   - Five specific terms to search for
2. It checks the presence of each term in the text.
3. It outputs a **Term Incidence Matrix** showing:
   - `1` if the term is found  
   - `0` if the term is not found

---

## 🧠 Example

**Input:**
Enter text: The quick brown fox jumps over the lazy dog
Enter term 1: fox
Enter term 2: dog
Enter term 3: cat
Enter term 4: quick
Enter term 5: mouse


**Output:**
| Term  | Found |
|--------|--------|
| fox    | 1 |
| dog    | 1 |
| cat    | 0 |
| quick  | 1 |
| mouse  | 0 |

---

## 🚀 Run the Script

Make sure you have Perl installed, then run:

```bash
perl "Term Incidence Matrix for a single document and five terms userinput.pl"

📄 Notes

1. Designed for basic text analysis and NLP demonstrations.
2. Ideal for students learning about term frequency and document representation.

👨‍💻 Author
Marwan M. Al Omari


---

## 📚 **2. README for `term-document matrix.pl`**

```markdown
# 🗂️ Term-Document Matrix Generator

> A Perl script to generate a **Term-Document Matrix (TDM)** representing the frequency of terms across multiple documents.

---

## 📘 Overview
This script builds a **Term-Document Matrix** — a core concept in **text mining** and **information retrieval**.  
It shows how many times each term appears across a set of documents, enabling analysis like document similarity or keyword extraction.

---

## ⚙️ Features
- Accepts multiple documents for analysis  
- Tokenizes text and counts occurrences of each term  
- Outputs a **matrix** where:
  - Rows = Terms  
  - Columns = Documents  
  - Values = Frequency of term occurrences

---

## 🧠 Example

**Input:**
Document 1: The quick brown fox
Document 2: The lazy dog sleeps


**Output:**
| Term   | Doc1 | Doc2 |
|--------|------|------|
| the    | 1 | 1 |
| quick  | 1 | 0 |
| brown  | 1 | 0 |
| fox    | 1 | 0 |
| lazy   | 0 | 1 |
| dog    | 0 | 1 |
| sleeps | 0 | 1 |

---

## 🚀 Run the Script

Run the program in your terminal:
```bash
perl term-document\ matrix.pl
Make sure the script and text files (if used) are in the same directory.

📄 Notes

1. Useful for NLP preprocessing, information retrieval, and vector space modeling.
2. Can be extended to calculate TF-IDF or cosine similarity.

👨‍💻 Author

Marwan M. Al Omari

🧾 License

This repository is provided for academic and educational purposes.
You are free to explore, modify, and build upon it for research, NLP, and linguistic development projects.
