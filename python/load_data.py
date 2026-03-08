import pandas as pd
from sqlalchemy import create_engine
from db_config_example import DB_CONFIG

# database connection
engine = create_engine(
    f"postgresql+psycopg2://{DB_CONFIG['user']}:{DB_CONFIG['password']}@"
    f"{DB_CONFIG['host']}:{DB_CONFIG['port']}/{DB_CONFIG['database']}"
)

with engine.connect() as conn:
    print("Connected to PostgreSQL successfully!")


# load csv files
customers = pd.read_csv("data/customers.csv")
products = pd.read_csv("data/products.csv")
orders = pd.read_csv("data/orders.csv")

# load into database
customers.to_sql("raw_customers", engine, if_exists="replace", index=False)
products.to_sql("raw_products", engine, if_exists="replace", index=False)
orders.to_sql("raw_orders", engine, if_exists="replace", index=False)

print("Data successfully loaded into SQL database")