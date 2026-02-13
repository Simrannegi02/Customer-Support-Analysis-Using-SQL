Customer Support Ticket Analysis (SQL Project)
 Project Overview

This project focuses on analyzing customer support ticket data using PostgreSQL.
The objective is to evaluate ticket distribution, SLA compliance, customer satisfaction (CSAT), and agent performance to generate actionable business insights.

🗂 Database Schema
-- Agents Table

Contains agent details including:

Agent ID

Agent Name

Team (L1 / L2)

Experience (Years)

-- Support Tickets Table

Contains ticket-level information:

Ticket ID

Customer ID

Issue Type

Created Date

Resolved Date

Status (Open / Closed)

CSAT Score

SLA Hours

Assigned Agent ID

📈 Key Analysis Performed
# Ticket Volume Analysis

Total tickets count

Status-wise distribution (Open vs Closed)

Monthly ticket trends

# Issue Type Distribution

Most frequent issue categories

Ticket count by issue type

# Resolution Metrics

Average resolution time (in days)

SLA compliance percentage

# Customer Satisfaction (CSAT)

Overall average CSAT

Agent-wise CSAT performance

Issue-wise CSAT analysis

Monthly CSAT trend

# Agent Performance Analysis

Agent workload distribution

Agent-wise average CSAT

Agent ranking using SQL Window Functions

🛠 SQL Concepts Used

Aggregations (COUNT, AVG, SUM)

CASE WHEN statements

Window Functions (RANK)

DATE functions (DATE_TRUNC)

GROUP BY & ORDER BY

Foreign Key Relationships

📊 Business Insights Generated

Identified top recurring support issues.

Measured SLA adherence percentage.

Ranked agents based on CSAT performance.

Analyzed monthly ticket volume trends.

Evaluated customer satisfaction patterns.

🚀 Tools Used

PostgreSQL

SQL

VS Code

GitHub

## 📊 Sample Output

###  SLA Compliance Percentage
This query calculates the percentage of tickets resolved within SLA.

![SLA Compliance](sla_compliance.png)

---

###  Agent Performance Ranking (Based on CSAT)
Agents are ranked using SQL Window Function (RANK) based on average CSAT score for closed tickets.

![Agent Ranking](Agent_ranking.png)


-- Author

Simran Negi
Aspiring Data Analyst
Passionate about data-driven decision making and business insights.
