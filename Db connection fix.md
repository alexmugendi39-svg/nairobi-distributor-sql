DB Connection Fix - Checklist
What DB? PostgreSQL / MySQL / SQL Server / SQLite?
What is exact error? Copy-paste it.
Where is server? localhost / Render / Neon / Railway?
Quick checks:

Is server running? Postgres: pg_isready, MySQL: mysql -u root -p
Host/Port: Postgres 5432, MySQL 3306, SQL Server 1433. localhost vs 127.0.0.1 matters.
Firewall / remote: host must allow your IP, pg_hba.conf / bind-address must allow remote.
Try GUI first: pgAdmin / MySQL Workbench / DBeaver. If GUI fails, code will fail too.
Driver: pip install psycopg2-binary (Postgres), pymysql (MySQL), pyodbc (SQL Server)
Connection string: postgresql://user:password@localhost:5432/dbname
Workaround: main.py uses pandas DataFrames with same schema, so all 3 queries run without live DB. Later replace with pd.read_sql(sql, engine).

