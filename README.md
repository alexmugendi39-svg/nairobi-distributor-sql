Nairobi Distributor - Which Customers Drive Revenue?
Business Question
Which customers drive the most revenue, and are top customers concentrated in one county?

Data
customers(customer_id, customer_name, county, account_tier)
orders(order_id, customer_id, order_date, amount)
Queries
1. JOIN - Each order with account tier
SQL: SELECT o.order_id, c.customer_name, c.county, c.account_tier, o.amount FROM orders o JOIN customers c ON o.customer_id = c.customer_id;
Answers: What tier was each order from?
Why a sales manager cares: See if Gold/Platinum actually order more. Bronze customers who order a lot are upgrade candidates. Platinum who rarely order need retention.

2. Total spend per customer, only >3 orders
SQL: SELECT c.customer_name, COUNT(o.order_id) AS order_count, SUM(o.amount) AS total_spend FROM orders o JOIN customers c ON o.customer_id=c.customer_id GROUP BY c.customer_name HAVING COUNT(o.order_id) > 3;
Answers: Who are repeat high-spenders, not one-off big orders?
Why a sales manager cares: Filters noise. Repeat buyers are predictable revenue. This is your VIP call list, discount/credit priority, and stock-planning base.

3. Top customer per county (window function)
SQL: SELECT * FROM (SELECT c.county, c.customer_name, SUM(o.amount) AS total, ROW_NUMBER() OVER (PARTITION BY c.county ORDER BY SUM(o.amount) DESC) AS rn FROM orders o JOIN customers c ON o.customer_id=c.customer_id GROUP BY c.county, c.customer_name) t WHERE rn = 1;
Answers: Who is #1 in each county?
Why a sales manager cares: Shows geographic concentration risk. If most revenue is Nairobi alone, a Nairobi disruption hurts everything. If each county has a strong leader, build county reps/routes around them.

How to Run
pip install pandas
python main.py

Pricing Note
SQL reporting work at this level: KES 5,000 - KES 15,000 per report/dashboard, depending on data cleaning and revisions.

