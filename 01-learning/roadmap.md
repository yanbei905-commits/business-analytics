# Learning Roadmap | 我的商业分析 SQL + Python 学习路线图

**中文**  
背景：工商管理专业，目标是就业 + 科研能力 + 商业分析硕士申请（回国工作 & 海硕双轨）。

**English**  
Background: Business Administration major. Goals: employment + research capability + Master’s applications in Business Analytics (dual track: jobs in China & overseas Master’s).

---

## Overall Plan | 总体计划

| Stage | Content | Duration | Target Output |
|-------|---------|----------|---------------|
| 1 | SQL basics + business metrics | 3–4 weeks | Independently write business queries |
| 2 | Python basics + Pandas | 4–5 weeks | Clean and analyze tabular data |
| 3 | SQL + Python integration | 2–3 weeks | Automate data extraction + analysis |
| 4 | Visualization + reporting | 2 weeks | Produce professional charts and conclusions |
| 5 | Complete project portfolio | Ongoing | 2–3 resume/application-ready projects |

Daily commitment: 1.5–3 hours. Consistency matters more than speed.

---

## Stage 1: SQL Fundamentals (Business Analytics Focus)

### Core Skills | 核心技能
- SELECT, WHERE, ORDER BY, LIMIT
- Aggregation: COUNT, SUM, AVG, MAX, MIN
- GROUP BY + HAVING
- JOIN (INNER / LEFT / RIGHT)
- Subqueries & CTEs (WITH)
- Window functions (ROW_NUMBER, RANK, LAG/LEAD, SUM OVER)

### Business Metrics Practice | 业务指标练习重点
- Sales / order volume / average order value
- Repeat purchase rate, rough retention
- Category / store / time-dimension comparisons
- Year-over-year (YoY), month-over-month (MoM)

### Checkpoint | 检查点
Independently write a query for: monthly category sales ranking + share + YoY.

---

## Stage 2: Python Basics + Pandas for Business

### Core Skills | 核心技能
- Python basics (variables, lists, dictionaries, functions, conditionals, loops)
- Pandas: read CSV/Excel, filter, group-aggregate, merge, missing-value handling
- Data type conversion, datetime handling
- Replicate SQL logic with Pandas

### Checkpoint | 检查点
Complete with Pandas: load sales data → clean → calculate core KPIs by channel/category → output tables.

---

## Stage 3: SQL + Python Integration

Connect databases with `sqlite3` or `SQLAlchemy`, execute SQL in Python, load results into DataFrames, simple automation.

### Checkpoint | 检查点
Script: connect to sample DB → run business SQL → secondary analysis with Pandas → generate charts.

---

## Stage 4–5: Visualization, Reporting & Projects

Choose appropriate charts, write insights + recommendations. Build at least 3 portfolio projects (business-oriented, customer RFM, research-style).

---

## Learning Principles | 我坚持的学习原则

**中文**  
1. 永远带着业务问题学  
2. SQL 和 Python 交叉练  
3. 尽早做项目，边学边产出  
4. 用 Markdown 记录过程和项目 README  
5. 项目描述尽量中英双语

**English**  
1. Always learn with a business question in mind  
2. Cross-practice SQL and Python  
3. Start projects early; produce while learning  
4. Document in Markdown  
5. Keep project descriptions bilingual when possible
