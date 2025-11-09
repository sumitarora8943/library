# 📘 Library Management System – PostgreSQL Practice Project  
### By Sumit Arora | SQL & Database Project 2025  

---

## 🧩 Project Overview  

This project represents a **real-world Library Management System** implemented in **PostgreSQL**, showcasing both **database design** and **hands-on SQL practice**.  
It covers everything from **basic SELECT statements** to **advanced JOINs, GROUP BY, subqueries**, and **data analytics queries** — perfect for learners and professionals looking to strengthen SQL fundamentals.

---

## 🏗️ Database Schema  

The project includes **six core tables** representing real library operations:  

| Table | Description |
|-------|--------------|
| **branch** | Stores branch IDs, addresses, and contact info |
| **employees** | Tracks employee details, positions, and salaries |
| **books** | Contains book titles, categories, authors, publishers, and rental prices |
| **members** | Records member names, addresses, and registration dates |
| **issue_status** | Logs book issues with references to members, employees, and books |
| **return_status** | Captures book return details linked to issues |

### 🔗 Key Relationships
- `branch → employees`
- `employees → issue_status`
- `members → issue_status`
- `books → issue_status`
- `issue_status → return_status`

---

## 🧠 Learning Objectives  

This project progresses across **6 skill levels**, each focusing on specific SQL concepts.

### **Level 1 – Basic SELECT & Filtering**
- Retrieve all data from `books`, `employees`, and `members`  
- Apply `WHERE` conditions to filter by date, price, or availability  
- Use pattern matching with `LIKE` and `LOWER()`

### **Level 2 – Sorting & Organization**
- Sort results using `ORDER BY` and multi-level sorting  
- Combine category-based sorting with alphabetical order  
- Present data clearly using ascending/descending views  

### **Level 3 – Advanced Filtering**
- Use `LIKE`, `IN`, and `BETWEEN` for dynamic filtering  
- Search by multiple attributes such as authors or publishers  
- Identify specific records like books priced between two values  

### **Level 4 – JOIN Operations**
- Connect multiple tables using `INNER JOIN`, `LEFT JOIN`, and `GROUP BY`  
- Match issued books with members and employees  
- Track unreturned books and find branch-wise issue counts  

### **Level 5 – Aggregation & GROUP BY**
- Count total books, members, and issues  
- Compute branch-wise total salaries using `SUM()`  
- Analyze category averages with `AVG()` and price extremes with `MIN()` / `MAX()`  

### **Level 6 – Subqueries & Advanced Filtering**
- Identify books never issued using `LEFT JOIN ... WHERE NULL`  
- Combine multiple filters for deeper insights  
- Develop professional SQL logic for reporting  

---

## 🧾 Example Queries  

```sql
-- Find all issued books that have not yet been returned
SELECT 
  i.issued_id,
  i.issued_book_name
FROM issue_status i
LEFT JOIN return_status r
  ON i.issued_id = r.issued_id
WHERE r.return_id IS NULL;

-- Show total salary per branch
SELECT 
  b.branch_id,
  SUM(e.salary) AS total_salary
FROM branch b
JOIN employees e
  ON e.branch_id = b.branch_id
GROUP BY b.branch_id;
