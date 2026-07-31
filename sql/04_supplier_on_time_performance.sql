-- 计算各供应商的准时交付率。

SELECT
  s.supplier_id,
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
GROUP BY
  s.supplier_id,
  s.supplier_name
ORDER BY on_time_rate_pct ASC;
