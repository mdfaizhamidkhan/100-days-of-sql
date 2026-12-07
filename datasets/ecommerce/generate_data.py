"""Build the synthetic e-commerce data. Fixed seed, so the output is repeatable.
Usage: python3 datasets/ecommerce/generate_data.py   (from the project root)
"""
import random
from datetime import date, timedelta
from pathlib import Path

OUT = Path("sql/day-01/insert_data.sql")
if OUT.exists():
    raise SystemExit(f"{OUT} already exists; not overwriting.")

rng = random.Random(100)

categories = ["Electronics", "Home & Kitchen", "Fitness", "Stationery", "Accessories"]

# (name, category_id, price, popularity weight)
products = [
    ("Wireless Mouse", 1, 18.99, 9), ("Mechanical Keyboard", 1, 69.00, 4),
    ("USB-C Charger", 1, 24.50, 10), ("Bluetooth Earbuds", 1, 49.99, 8),
    ("Webcam 1080p", 1, 39.00, 3), ("Portable SSD 1TB", 1, 109.00, 2),
    ("Steel Water Bottle", 2, 14.99, 10), ("Non-stick Pan", 2, 29.50, 5),
    ("Electric Kettle", 2, 34.00, 5), ("Coffee Grinder", 2, 44.00, 3),
    ("Storage Box Set", 2, 22.00, 4), ("Air Fryer", 2, 119.00, 2),
    ("Yoga Mat", 3, 21.00, 7), ("Resistance Bands", 3, 12.50, 8),
    ("Adjustable Dumbbell", 3, 89.00, 2), ("Skipping Rope", 3, 7.99, 6),
    ("Foam Roller", 3, 19.00, 3), ("A5 Notebook", 4, 5.50, 9),
    ("Gel Pen Pack", 4, 6.99, 9), ("Desk Planner", 4, 11.00, 4),
    ("Sticky Notes", 4, 3.99, 7), ("Highlighter Set", 4, 5.99, 5),
    ("Laptop Sleeve", 5, 17.00, 6), ("Canvas Backpack", 5, 42.00, 5),
    ("Phone Stand", 5, 9.99, 7), ("Cable Organizer", 5, 8.50, 6),
    ("Travel Pouch", 5, 13.00, 4), ("Sunglasses", 5, 26.00, 3),
    # Never ordered, on purpose (needed for Day 9)
    ("Smart Notebook", 4, 31.00, 0), ("Ceramic Planter", 2, 16.00, 0),
]

first = ["Aarav", "Priya", "Daniel", "Sofia", "Omar", "Mei", "Lucas", "Fatima", "Noah", "Ananya",
         "Ethan", "Zara", "Kenji", "Amara", "Diego", "Nadia", "Rohan", "Elena", "Samuel", "Isha"]
last = ["Khan", "Sharma", "Silva", "Chen", "Rahman", "Garcia", "Okafor", "Das", "Miller", "Haddad"]
cities = ["Austin", "Boston", "Chicago", "Denver", "Seattle"]

START, END = date(2025, 1, 1), date(2026, 11, 30)

def day_between(a, b):
    return a + timedelta(days=rng.randint(0, (b - a).days))

names = [f"{f} {l}" for f in first for l in last]
rng.shuffle(names)
customers = [(i, names[i - 1], rng.choice(cities), day_between(START, date(2026, 9, 30)))
             for i in range(1, 201)]

# Customers 181-200 never order (needed for Day 3)
buyers = customers[:180]
drafts = []
for _ in range(1500):
    cid, _, _, signup = rng.choice(buyers)
    status = rng.choices(["completed", "cancelled", "returned"], [88, 8, 4])[0]
    drafts.append((day_between(signup, END), cid, status))
drafts.sort()
orders = [(i, cid, d, status) for i, (d, cid, status) in enumerate(drafts, 1)]

ids = list(range(1, len(products) + 1))
weights = [p[3] for p in products]
items = []
for oid, *_ in orders:
    wanted = rng.choices([1, 2, 3, 4], [45, 30, 17, 8])[0]
    chosen = []
    while len(chosen) < wanted:
        pid = rng.choices(ids, weights)[0]
        if pid not in chosen:
            chosen.append(pid)
    for pid in chosen:
        qty = rng.choices([1, 2, 3], [75, 19, 6])[0]
        items.append((len(items) + 1, oid, pid, qty, products[pid - 1][2]))

def lit(v):
    if isinstance(v, int):
        return str(v)
    if isinstance(v, float):
        return f"{v:.2f}"
    return "'" + str(v).replace("'", "''") + "'"

def insert(table, cols, rows):
    body = ",\n".join("  (" + ", ".join(map(lit, r)) + ")" for r in rows)
    return f"INSERT INTO {table} ({cols}) VALUES\n{body};\n"

parts = [
    "-- Synthetic data made by datasets/ecommerce/generate_data.py. Run after schema.sql.\n"
    "USE sql100_ecommerce;\nSTART TRANSACTION;\n",
    insert("categories", "category_id, category_name", list(enumerate(categories, 1))),
    insert("products", "product_id, product_name, category_id, list_price",
           [(i, p[0], p[1], p[2]) for i, p in enumerate(products, 1)]),
    insert("customers", "customer_id, customer_name, city, signup_date", customers),
    insert("orders", "order_id, customer_id, order_date, status", orders),
    insert("order_items", "order_item_id, order_id, product_id, quantity, unit_price", items),
    "COMMIT;\n",
]
OUT.write_text("\n".join(parts))
print(f"products={len(products)} customers={len(customers)} orders={len(orders)} order_items={len(items)}")
