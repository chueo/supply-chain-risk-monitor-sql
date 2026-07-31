-- 供应链风险汇总查询。
-- 汇总客户交付、库存和供应商履约的主要指标。

-- 1. 客户订单交付概览
SELECT
  COUNT(*) AS total_sales_orders,
  SUM(
    CASE
      WHEN actual_delivery_date > expected_delivery_date THEN 1
      ELSE 0
    END
  ) AS delayed_orders,
  ROUND(
    SUM(
      CASE
        WHEN actual_delivery_date > expected_delivery_date THEN 1
        ELSE 0
      END
    ) * 100.0 / COUNT(*),
    2
  ) AS delay_rate_pct
FROM sales_orders;

-- 2. 库存风险概览
SELECT
  COUNT(*) AS total_inventory_records,
  SUM(
    CASE
      WHEN stock_qty < safety_stock THEN 1
      ELSE 0
    END
  ) AS low_stock_records,
  ROUND(
    SUM(
      CASE
        WHEN stock_qty < safety_stock THEN 1
        ELSE 0
      END
    ) * 100.0 / COUNT(*),
    2
  ) AS low_stock_rate_pct
FROM inventory;

-- 3. 供应商交付概览
SELECT
  s.supplier_name,
  COUNT(*) AS total_purchase_orders,
  SUM(
    CASE
      WHEN po.actual_delivery_date <= po.expected_delivery_date THEN 1
      ELSE 0
    END
  ) AS on_time_purchase_orders,
  ROUND(
    SUM(
      CASE
        WHEN po.actual_delivery_date <= po.expected_delivery_date THEN 1
        ELSE 0
      END
    ) * 100.0 / COUNT(*),
    2
  ) AS on_time_rate_pct
FROM purchase_orders po
JOIN suppliers s
  ON po.supplier_id = s.supplier_id
GROUP BY s.supplier_name
ORDER BY on_time_rate_pct ASC;

-- 4. 优先关注的补货清单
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
