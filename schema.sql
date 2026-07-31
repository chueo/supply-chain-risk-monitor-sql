DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS sales_orders;
DROP TABLE IF EXISTS purchase_orders;

CREATE TABLE products (
  product_id TEXT PRIMARY KEY,
  sku TEXT NOT NULL,
  product_name TEXT NOT NULL,
  category TEXT NOT NULL,
  unit_price REAL NOT NULL,
  unit_cost REAL NOT NULL
);

CREATE TABLE inventory (
  warehouse_id TEXT NOT NULL,
  product_id TEXT NOT NULL,
  stock_qty INTEGER NOT NULL,
  safety_stock INTEGER NOT NULL,
  last_updated TEXT NOT NULL
);

CREATE TABLE suppliers (
  supplier_id TEXT PRIMARY KEY,
  supplier_name TEXT NOT NULL,
  country TEXT NOT NULL,
  standard_lead_time_days INTEGER NOT NULL
);

CREATE TABLE sales_orders (
  order_id TEXT PRIMARY KEY,
  customer_region TEXT NOT NULL,
  product_id TEXT NOT NULL,
  order_qty INTEGER NOT NULL,
  order_date TEXT NOT NULL,
  expected_delivery_date TEXT NOT NULL,
  actual_delivery_date TEXT NOT NULL,
  status TEXT NOT NULL
);

CREATE TABLE purchase_orders (
  po_id TEXT PRIMARY KEY,
  supplier_id TEXT NOT NULL,
  product_id TEXT NOT NULL,
  order_qty INTEGER NOT NULL,
  order_date TEXT NOT NULL,
  expected_delivery_date TEXT NOT NULL,
  actual_delivery_date TEXT NOT NULL,
  status TEXT NOT NULL
);
