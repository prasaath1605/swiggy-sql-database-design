# 🚀 Swiggy Database Design & Analytics (PostgreSQL)

![PostgreSQL](https://img.shields.io/badge/Database-PostgreSQL-blue)
![SQL](https://img.shields.io/badge/Language-SQL-orange)
![Status](https://img.shields.io/badge/Project-Complete-brightgreen)

---

## 📌 Overview

## 📌 Project Overview

This project presents a **production-inspired relational database design** for a Swiggy-like food delivery platform using PostgreSQL.

It models the complete order lifecycle — from user registration to delivery and payment — while demonstrating strong SQL fundamentals such as normalization, joins, and business analytics.

The repository is structured so recruiters can:

* ✅ Create schema
* ✅ Load sample data
* ✅ Run business analytics
* ✅ Verify relationships

—all within minutes.

---

## 📄 Detailed Design

👉 **[View Full Design Document] : https://docs.google.com/document/d/14OnfW_EmkRINIHF7eHPjeqwNKg7_DLg_QH3TM9Ouiv8/edit?usp=sharing**

The PDF contains detailed system thinking, entity relationships, and architectural decisions.	

---

## 🛠️ Tech Stack

* **Database:** PostgreSQL
* **Language:** SQL
* **Design:** 3NF Normalized Schema
* **Constraints:** PK, FK, UNIQUE, CHECK

---

## 🧩 Key Tables

* Users
* Addresses
* Restaurants
* Menu_Items
* Orders
* Order_Items
* Delivery_Partners
* Reviews
* Payments

---

## ⚙️ How to Run

```sql
-- 1. Run schema
schema.sql

-- 2. Load sample data
sample_data.sql

-- 3. Execute analytics
sample_queries.sql
```

> ✅ Sample data script is rerunnable using TRUNCATE.

---

## 📊 Business Queries Demonstrated

* Top rated restaurants
* User order history
* Revenue per restaurant
* Most popular menu items
* Delivery partner performance
* Average order value
* Users with no orders (churn)

---

## 🚀 Key Strengths

✔ Fully normalized (3NF)
✔ Strong referential integrity
✔ Real-world order modeling
✔ Clean and rerunnable scripts
✔ Interview-ready SQL analytics

---

## 🔮 Future Improvements

* Real-time delivery tracking
* Index optimization
* Stored procedures
* Partitioning for scale

---

## 👨‍💻 Author

**N M Guru Prasaath**
Aspiring Data Engineer / Data Science Enthusiast

---

⭐ *If you find this project useful, consider starring the repo.*

---

### 💬 Quick Run Note

> Execute `schema.sql` → `sample_data.sql` → `sample_queries.sql` in PostgreSQL.

---
