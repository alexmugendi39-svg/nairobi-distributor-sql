import pandas as pd
customers = pd.DataFrame([
    {"customer_id": 1, "customer_name": "Mama Mboga Supplies", "county": "Nairobi", "account_tier": "Gold"},
    {"customer_id": 2, "customer_name": "Rift Valley Retail", "county": "Nakuru", "account_tier": "Silver"},
    {"customer_id": 3, "customer_name": "Coastline Traders", "county": "Mombasa", "account_tier": "Gold"},
    {"customer_id": 4, "customer_name": "Mt Kenya Wholesalers", "county": "Nyeri", "account_tier": "Bronze"},
    {"customer_id": 5, "customer_name": "Lake Basin Distributors", "county": "Kisumu", "account_tier": "Silver"},
    {"customer_id": 6, "customer_name": "Capital Grocers", "county": "Nairobi", "account_tier": "Platinum"},
    {"customer_id": 7, "customer_name": "Isiolo Corner Shop", "county": "Isiolo", "account_tier": "Bronze"},
])
orders = pd.DataFrame([
    {"order_id": 101, "customer_id": 1, "amount": 45000},
    {"order_id": 102, "customer_id": 1, "amount": 52000},
    {"order_id": 103, "customer_id": 1, "amount": 38000},
    {"order_id": 104, "customer_id": 1, "amount": 61000},
    {"order_id": 105, "customer_id": 2, "amount": 22000},
    {"order_id": 106, "customer_id": 2, "amount": 19000},
    {"order_id": 107, "customer_id": 3, "amount": 88000},
    {"order_id": 108, "customer_id": 3, "amount": 92000},
    {"order_id": 109, "customer_id": 3, "amount": 75000},
    {"order_id": 110, "customer_id": 3, "amount": 81000},
    {"order_id": 111, "customer_id": 4, "amount": 15000},
    {"order_id": 112, "customer_id": 4, "amount": 17000},
    {"order_id": 113, "customer_id": 5, "amount": 34000},
    {"order_id": 114, "customer_id": 5, "amount": 36000},
    {"order_id": 115, "customer_id": 5, "amount": 31000},
    {"order_id": 116, "customer_id": 5, "amount": 42000},
    {"order_id": 117, "customer_id": 6, "amount": 120000},
    {"order_id": 118, "customer_id": 6, "amount": 98000},
    {"order_id": 119, "customer_id": 6, "amount": 110000},
    {"order_id": 120, "customer_id": 6, "amount": 105000},
    {"order_id": 121, "customer_id": 7, "amount": 12000},
    {"order_id": 122, "customer_id": 7, "amount": 14000},
])
print("QUERY 1: JOIN - Each order with account tier")
q1 = orders.merge(customers, on="customer_id", how="inner")
print(q1[["order_id","customer_name","county","account_tier","amount"]].to_string(index=False))
print("\nQUERY 2: Total spend per customer, only >3 orders")
q2 = q1.groupby(["customer_name","county","account_tier"], as_index=False).agg(order_count=("order_id","count"), total_spend=("amount","sum"))
q2 = q2[q2["order_count"] > 3].sort_values("total_spend", ascending=False)
print(q2.to_string(index=False))
print("\nQUERY 3: Top customer per county (window function)")
spend = q1.groupby(["county","customer_name","account_tier"], as_index=False).agg(total_spend=("amount","sum"))
spend["rn"] = spend.groupby("county")["total_spend"].rank(method="first", ascending=False)
q3 = spend[spend["rn"]==1].sort_values("total_spend", ascending=False).drop(columns="rn")
print(q3.to_string(index=False))
