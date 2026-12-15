# SQL Exercises: SELECT, WHERE, ORDER BY, LIMIT

This assignment contains eight SQL queries and one conceptual answer in the original question order.

## Step 1: Start PostgreSQL

Run in your terminal:

```bash
docker start pg
```

Use the existing course database, already seeded with the users and products tables.

## Step 2: Open the SQL script

Open [select_where_order_by_limit.sql](select_where_order_by_limit.sql) in DBeaver and select your course PostgreSQL connection. Execute each query separately with Command+Enter on macOS or Ctrl+Enter on Windows/Linux. Alternatively, in an existing psql session use the \i command with the downloaded script's path.

## Step 3: Check the results

| Question | Columns | Expected result |
| --- | --- | --- |
| 1 | email, full_name | All admins |
| 2 | name, price | Electronics under 50, cheapest first |
| 3 | email, created_at | Up to 10 newest accounts |
| 4 | name, category, price | Names containing Keyboard, alphabetical order |
| 5 | full_name, email | Names beginning with uppercase A |
| 6 | name, price | Up to 5 cheapest Furniture products |
| 7 | name, category, price | Up to 10 products from 100 to 200 inclusive, descending price |
| 8 | name, price | Rows 6 through 10 in descending price order |

## Question 9: Conceptual answer

A foreign key in orders would most likely reference users.id. This is a good primary key because it is unique, non-null, and stable, allowing each order to refer to a specific user.

## Verification

All eight queries were executed against synthetic test data in SQLite with case-sensitive LIKE enabled, and their result columns and row counts were checked. The actual PostgreSQL course database was not accessible during preparation, so verify the real results in DBeaver or psql. No course data or credentials are included.
