import random
from datetime import date, timedelta

random.seed(42)

first_names = [
    "Hetvi", "Deepika", "Yash", "Krushnakant",
    "Kriti", "Mitali", "Kunjal", "Rishi",
    "Oory", "Shree", "Shridhha", "Keya"
]

surnames = [
    "Shah", "Gadhiya", "Shighaniya",
    "Desai", "Malviya", "Rio"
]

areas = [
    "Bopal", "Satellite", "Gota", "Naroda",
    "Maninagar", "Thaltej", "Vastrapur", "Chandkheda"
]

meal_types = ["Veg", "Jain", "Diet", "Regular"]
start_date = date(2026, 1, 1)
with open("tiffin_seed.sql", "w", encoding="utf-8") as file:
    file.write("DROP TABLE IF EXISTS tiffin_orders;\n")
       
    file.write("""
CREATE TABLE tiffin_orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    area VARCHAR(50),
    meal_type VARCHAR(20),
    quantity INT,
    price_inr INT,
    order_date DATE,
    delivery_minutes INT,
    rating INT
);
""")
    for order_id in range(1, 301):

        customer_name = random.choice(first_names) + " " + random.choice(surnames)
        area = random.choice(areas)
        meal_type = random.choice(meal_types)

        quantity = random.randint(1, 5)
        price_inr = random.randint(60, 250)

        order_date = start_date + timedelta(days=random.randint(0, 89))

        delivery_minutes = random.randint(15, 70)
        rating = random.randint(1, 5)

        file.write(
            f"INSERT INTO tiffin_orders VALUES "
            f"({order_id}, '{customer_name}', '{area}', '{meal_type}', "
            f"{quantity}, {price_inr}, '{order_date}', "
            f"{delivery_minutes}, {rating});\n"
        )