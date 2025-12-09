# Senior Backend Engineer - SQL Assessment

Welcome to the technical assessment for the Senior Backend Engineer position. This exercise is designed to evaluate your SQL skills and problem-solving approach using **PostgreSQL** in a realistic business context.

## Overview

| | |
|---|---|
| **Duration** | Aproximatly 30-40 minutes |
| **Format** | Jupyter Notebook with SQL exercises |
| **Domain** | Lead Generation Platform |
| **Focus Areas** | Query writing, PostgreSQL features, performance optimization |

---

## Assessment Structure

The notebook contains **three tasks** of increasing complexity:

### Task 1: Buyer Performance Report (15 min)
Write a SQL query to generate a monthly performance report for buyers. This tests your ability to:
- Use PostgreSQL-specific features (`generate_series`, `FILTER`, `date_trunc`)
- Perform complex aggregations with CTEs
- Handle edge cases (division by zero, NULL values)
- Write readable, well-structured queries

### Task 2: Lead Matching Function (10 min)
Write a PostgreSQL function to find auctions that match a given lead. This tests your ability to:
- Work with PostgreSQL arrays (`= ANY()`, `@>`)
- Create functions with `RETURNS TABLE`
- Handle NULL semantics correctly
- Think about query optimization

### Task 3: Written Questions (10 min)
Answer three short questions about:
- Index strategy and query optimization
- Schema evolution and tradeoffs
- Handling concurrent database updates

---


## What We're Looking For

| Skill | Description |
|-------|-------------|
| **SQL Fluency** | Comfortable with CTEs, JOINs, aggregations, and conditional logic |
| **PostgreSQL Knowledge** | Familiarity with arrays, generate_series, FILTER clause, functions |
| **Edge Case Handling** | Anticipates and handles NULLs, empty results, division by zero |
| **Performance Awareness** | Understands indexing strategies and query optimization |
| **Communication** | Explains technical decisions clearly and concisely |

---

## Guidelines

- **Use any resources you need** - Documentation, notes, etc. are all fair game
- **Focus on correctness first** - A working solution is better than an optimized but broken one
- **Show your thinking** - Comments in your SQL are welcome but not required
- **Ask questions** - If something is unclear, reach out to your interviewer

---

## Submission

When you have completed the assessment:

1. **Save your notebook** 
2. **Submit**  via the method provided by your recruiter

---

## Questions?

If you encounter any technical issues or have questions about the assessment, please contact your interviewer.

---
---

Good luck! We look forward to reviewing your submission.
