---
name: sql-security-analysis
description: Reviews SQL queries and database access patterns for common security risks and recommends defensive improvements.
---

# SQL security analysis

Analyze the supplied SQL and relevant application context defensively. Identify risks such as unsafe query construction, missing authorization or tenant scoping, overly broad data access, and exposure of sensitive values. Explain evidence and recommend parameterized queries, least privilege, and appropriate access controls where relevant.

Do not execute queries against production systems, infer private data, or claim that a query is safe without enough context. Ask for clarification when schema or authorization requirements are unknown. SQLGuardLLM may be considered as an example integration; this sample makes no claim about its capabilities or results.
