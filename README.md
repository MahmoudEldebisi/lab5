# Lab 5 - Library (Problem 2)

Student: Ziad Mohamed Ahmed Mohamed - 2204169

## Requirements
- MySQL 8.0.31+ (INTERSECT / EXCEPT)
- Python 3 with `pip install -r website/requirements.txt`

## Run
1. Build the database:
   ```
   mysql -u root -p < problem2_DDL.sql
   mysql -u root -p < problem2_DML.sql
   ```
2. (Optional) run the queries in the client: `mysql -u root -p < problem2_Queries.sql`
3. Start the website:
   ```
   cd website
   export DB_USER=root DB_PASSWORD=yourpassword   # Windows: set DB_USER=root
   python app.py
   ```
4. Open http://127.0.0.1:5000 and click F2.1 ... F2.6.

Files: problem2_DDL.sql (7 tables + bonus view book_details), problem2_DML.sql (seed data),
problem2_Queries.sql (F2.1-F2.6).
