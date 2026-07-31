-- 按销售额给产品排序。

SELECT
  p.sku,
  p.product_name,
  p.category,
  SUM(so.order_qty) AS total_sales_qty,
  SUM(so.order_qty * p.unit_price) AS sales_value
FROM sales_orders so
JOIN products p
  ON so.product_id = p.product_id
GROUP BY
  p.sku,
  p.product_name,
  p.category
ORDER BY sales_value DESC;
