# Database Design

## Tables
- **EMPLOYEES**: Stores personal and employment details.
- **DEPARTMENTS**: Organizational units with locations and managers.
- **SALARY_HISTORY**: Tracks all salary changes for audit.
- **PERFORMANCE_REVIEWS**: Performance evaluations over time.
- **ATTENDANCE**: Daily clock-in/clock-out records.

## Relationships
- One department has many employees.
- One employee can have many salary changes, reviews, and attendance records.


## Entity Relationship Diagram (Mermaid)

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