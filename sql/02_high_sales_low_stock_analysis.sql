-- 找出销量较高、但库存不足的产品。
-- 先分别汇总销量和库存，再连接结果，避免库存被重复计算。

WITH sales_by_product AS (
  SELECT
    product_id,
    SUM(order_qty) AS total_sales_qty
  FROM sales_orders
  GROUP BY product_id
),
inventory_by_product AS (
  SELECT
    product_id,
    SUM(stock_qty) AS total_stock_qty,
    SUM(safety_stock) AS total_safety_stock
  FROM inventory
  GROUP BY product_id
)
SELECT
  p.product_id,
  p.sku,
  p.product_name,
  s.total_sales_qty,
  i.total_stock_qty,
  i.total_safety_stock
FROM products p
JOIN sales_by_product s
  ON p.product_id = s.product_id
JOIN inventory_by_product i
  ON p.product_id = i.product_id
WHERE
  s.total_sales_qty >= 60
  AND i.total_stock_qty < i.total_safety_stock
ORDER BY s.total_sales_qty DESC;
