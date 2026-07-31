-- 找出当前库存低于安全库存的产品。

SELECT
  i.warehouse_id,
  p.sku,
  p.product_name,
  p.category,
  i.stock_qty,
  i.safety_stock,
  i.safety_stock - i.stock_qty AS shortage_qty
FROM inventory i
JOIN products p
  ON i.product_id = p.product_id
WHERE i.stock_qty < i.safety_stock
ORDER BY shortage_qty DESC;
