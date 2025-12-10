# Senior Backend Engineer - SQL Assessment

Welcome to the technical assessment for the Senior Backend Engineer position. This exercise evaluates your SQL skills using **PostgreSQL** in a realistic business context.

## Overview

| | |
|---|---|
| **Duration** | 30-40 minutes |
| **Format** | Jupyter Notebook with SQL exercises |
| **Domain** | Lead Generation Platform |

---

## Getting Started

### Step 1: Clone the Repository

```bash
git clone <repository-url>
cd BrightBit
```

### Step 2: Create Your Working Branch

Create a new branch using your name:

```bash
git checkout -b assessment/<your-name>
# Example: git checkout -b assessment/john-doe
```

### Step 3: Choose Your Setup Option

Choose **one** setup option and click the notebook link to get started:

| Option | Notebook | Best For | Requirements |
|--------|----------|----------|--------------|
| **A: Docker** | [sql_assessment_docker.ipynb](sql_assessment_docker.ipynb) | Quick setup, no local PostgreSQL needed | Docker Desktop |
| **B: Local** | [sql_assessment_local.ipynb](sql_assessment_local.ipynb) | If you already have PostgreSQL installed | PostgreSQL 14+, Python 3.10+ |

Each notebook contains complete setup instructions. Follow the steps in the notebook you choose.

### Step 4: Complete the Assessment

Work through the tasks in the notebook, making sure to:
- Run all SQL cells so outputs are visible
- Answer all written questions
- Save your notebook frequently

---

## Assessment Structure

| Task | Description | Time |
|------|-------------|------|
| **Task 1** | Buyer Performance Report - Write a SQL query with CTEs and aggregations | 15 min |
| **Task 2** | Lead Matching Function - Create a PostgreSQL function with array handling | 10 min |
| **Task 3** | Written Questions - Answer questions on indexing, schema design, and concurrency | 10 min |

---

## What We're Looking For

- **SQL Fluency** — CTEs, JOINs, aggregations, conditional logic
- **PostgreSQL Knowledge** — Arrays, `generate_series`, `FILTER` clause, functions
- **Edge Case Handling** — NULLs, empty results, division by zero
- **Performance Awareness** — Indexing strategies, query optimization
- **Communication** — Clear explanations of technical decisions

---

## Submission

When you have completed the assessment:

### 1. Save Your Work

Make sure all SQL cells have been executed and outputs are visible, then save the notebook (`Cmd/Ctrl + S`).

### 2. Commit Your Changes

```bash
git add .
git commit -m "Complete SQL assessment - <your-name>"
```

### 3. Push Your Branch

```bash
git push origin assessment/<your-name>
```

### 4. Create a Pull Request

1. Go to the repository on GitHub
2. Click **"Compare & pull request"** for your branch
3. Set the PR title: `SQL Assessment - <Your Name>`
4. In the description, include:
   - Which setup option you used (Docker or Local)
   - Any notes or assumptions you made
5. Click **"Create pull request"**

**Important:** Your notebook should include both your SQL code **and** the query results/outputs.

---

## Questions?

If you encounter technical issues or have questions, contact your interviewer.

---

Good luck!
