# Employee Management System - Oracle Database

## 📋 Project Overview

A comprehensive Employee Management System built with Oracle Database, demonstrating advanced SQL skills, PL/SQL programming, and database design principles.

## 🎯 Features

- **Employee Management**: Complete CRUD operations
- **Department Organization**: With managers and locations
- **Salary Tracking**: Full audit trail via triggers
- **Performance Reviews**: Rating and feedback system
- **Attendance Monitoring**: Daily tracking
- **Reporting**: Advanced analytics and dashboards

## 🏗️ Database Architecture


### Entity Relationship Diagram (Mermaid)
```mermaid
erDiagram
	DEPARTMENTS ||--o{ EMPLOYEES : has
	EMPLOYEES ||--o{ SALARY_HISTORY : changes
	EMPLOYEES ||--o{ PERFORMANCE_REVIEWS : reviews
	EMPLOYEES ||--o{ ATTENDANCE : records

	DEPARTMENTS {
		int dept_id PK
		string dept_name
	}
	EMPLOYEES {
		int emp_id PK
		int dept_id FK
		string first_name
		string last_name
		string email
	}
	SALARY_HISTORY {
		int history_id PK
		int emp_id FK
		number old_salary
		number new_salary
		date change_date
	}
	PERFORMANCE_REVIEWS {
		int review_id PK
		int emp_id FK
		int rating
		date review_date
	}
	ATTENDANCE {
		int attendance_id PK
		int emp_id FK
		date attendance_date
		string status
	}
```

### System Flowchart (Mermaid)
```mermaid
flowchart TD
	A[Employee] -->|Joins| B[Department]
	A -->|Has| C[Attendance]
	A -->|Receives| D[Performance Review]
	A -->|Salary Change| E[Salary History]
	B -->|Contains| A
	C -->|Belongs to| A
	D -->|For| A
	E -->|For| A
```


## 📊 Schema Overview

| Table                 | Description                | Key Columns                | Relationships                                      |
|-----------------------|----------------------------|----------------------------|----------------------------------------------------|
| `EMPLOYEES`           | Core employee data         | emp_id (PK), dept_id (FK), first_name, last_name, email | Many-to-One: DEPARTMENTS<br>One-to-Many: SALARY_HISTORY, PERFORMANCE_REVIEWS, ATTENDANCE |
| `DEPARTMENTS`         | Org structure              | dept_id (PK), dept_name    | One-to-Many: EMPLOYEES                             |
| `SALARY_HISTORY`      | Audit trail of salary changes | history_id (PK), emp_id (FK), old_salary, new_salary, change_date | Many-to-One: EMPLOYEES                              |
| `PERFORMANCE_REVIEWS` | Evaluation records         | review_id (PK), emp_id (FK), rating, review_date   | Many-to-One: EMPLOYEES                              |
| `ATTENDANCE`          | Time tracking              | attendance_id (PK), emp_id (FK), attendance_date, status | Many-to-One: EMPLOYEES                              |

## 🏅 Key Features Implemented

| Feature                        | Description                                                                 |
|--------------------------------|-----------------------------------------------------------------------------|
| Primary & Foreign Keys         | Enforce entity integrity and relationships                                  |
| Check & Unique Constraints     | Ensure data validity (e.g., salary > 0, unique email, unique daily attendance) |
| Triggers for Automatic Logging | Audit salary changes and other events automatically                         |
| Stored Procedures & Functions  | Encapsulate business logic and reusable operations                          |
| Views for Reporting            | Predefined queries for analytics and dashboards                             |
| Indexes for Speed              | Improve query performance on key columns                                    |

## ✅ Key Features Implemented

- ✅ Primary & Foreign Keys
- ✅ Check & Unique Constraints
- ✅ Triggers for automatic logging
- ✅ Stored Procedures & Functions
- ✅ Views for reporting
- ✅ Indexes for speed


## 📁 Project Folder Structure
```plaintext
employee-management-oracle/
├── README.md
├── database/
│   ├── schema.sql          -- Create tables
│   ├── sample_data.sql     -- Insert test data
│   ├── procedures.sql      -- Stored procedures
│   ├── functions.sql       -- Custom functions
│   ├── triggers.sql        -- Auto actions (e.g., salary history)
│   ├── views.sql           -- Pre-built complex queries
│   └── packages.sql        -- Optional: group related procedures/functions
├── queries/
│   ├── basic_queries.sql   -- Simple SELECTs
│   ├── advanced_queries.sql-- Joins, subqueries, analytics
│   └── reports.sql         -- Final reports for business
├── docs/
│   ├── database_design.md  -- Explanation of design choices
│   ├── er_diagram.png      -- ER Diagram image
│   └── flowchart.png       -- System workflow image
└── scripts/
	├── setup.sql           -- Run all files in order
	└── cleanup.sql         -- Drop everything (for testing)
```




## 🚀 Getting Started (Local Oracle in VS Code)

### 1. Prerequisites
- Oracle Database (XE or Docker)
- VS Code + Oracle Developer Tools

### 2. Clone & Setup
```bash
git clone https://github.com/yourusername/employee-management-oracle.git
cd employee-management-oracle