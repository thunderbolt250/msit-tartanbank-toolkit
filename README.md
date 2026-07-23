# TartanBank Toolkit

## Overview

The TartanBank Toolkit is a small banking operations toolkit developed as part of the MSIT Student Induction Programme. The project combines Bash scripting and Python object-oriented programming to automate the processing of daily bank transactions.

The toolkit prepares the working environment, processes transaction records, generates a daily report, and provides a summary of the processing results.

---

## Quiz

The repository includes a screenshot named **quiz_result.png** showing the successful completion of the provided Bash self-check quiz with a score of **4/4**.

---

## Bash vs Python

This project uses both Bash and Python because each language is best suited for different tasks.

### Bash Responsibilities

- Creating the required project folders.
- Checking that required files exist before execution.
- Hashing operator credentials.
- Running the complete toolkit from a single command.
- Automating the workflow and displaying a summary.

### Python Responsibilities

- Implementing the banking system using object-oriented programming.
- Managing bank accounts through the `Account` and `Ledger` classes.
- Reading transaction records from the CSV file.
- Processing deposits and withdrawals.
- Detecting declined withdrawals.
- Computing transaction statistics.
- Generating the daily report.

Using Bash for automation and Python for business logic makes the project modular, easier to maintain, and easier to understand.

---

## Biggest Challenge

The most challenging part of this assignment was understanding the relationship between the `Ledger` and `Account` classes.

Initially, it was confusing why updating an account through the `Ledger` did not affect another `Account` object with the same account ID. After testing the classes independently, it became clear that they were different objects in memory. Understanding object references and how the `Ledger` owns and manages multiple `Account` objects greatly improved my understanding of object-oriented programming.

---

## Project Structure

```
tartanbank-toolkit/
│
├── data/
│   └── transactions.csv
│
├── reports/
│
├── secrets/
│   ├── credentials.txt
│   └── operator.hash
│
├── src/
│   ├── bank.py
│   └── process.py
│
├── setup.sh
├── secure_creds.sh
├── run.sh
├── quiz.sh
├── quiz_result.png
├── README.md
└── .gitignore
```

---

## How to Run the Toolkit

Clone the repository:

```bash
git clone https://github.com/<YOUR_USERNAME>/msit-tartanbank-toolkit.git
```

Move into the project directory:

```bash
cd msit-tartanbank-toolkit
```

Make the Bash scripts executable:

```bash
chmod +x setup.sh
chmod +x secure_creds.sh
chmod +x run.sh
```

Run the toolkit:

```bash
./run.sh
```

The generated report will be saved in the **reports/** directory with the current date included in its filename.

---

## Technologies Used

- Bash
- Python 3
- Linux (WSL)
- Git
- GitHub

---

## Learning Outcomes

Through this assignment, I learned how to:

- Write and execute Bash scripts.
- Work with Linux command-line tools.
- Secure credentials using SHA-256 hashing.
- Design programs using object-oriented programming.
- Process CSV files using Python.
- Automate workflows using Bash.
- Use Git and GitHub for version control.
