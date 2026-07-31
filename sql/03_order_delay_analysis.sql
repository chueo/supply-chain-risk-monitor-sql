-- 找出晚于计划日期交付的客户订单。

SELECT
  so.order_id,
  so.customer_region,
  p.sku,
  p.product_name,
  so.order_qty,
  so.expected_delivery_date,
  so.actual_delivery_date,
  julianday(so.actual_delivery_date) - julianday(so.expected_delivery_date) AS delay_days
FROM sales_orders so
JOIN products p
  ON so.product_id = p.product_id
WHERE so.actual_delivery_date > so.expected_delivery_date
ORDER BY delay_days DESC;
