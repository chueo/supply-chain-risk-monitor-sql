# 数据字典

本文档说明项目里每张表的字段含义。

---

## products

产品主数据。

| 字段 | 含义 |
|---|---|
| product_id | 产品编号 |
| sku | 库存单位 |
| product_name | 产品名称 |
| category | 产品品类 |
| unit_price | 单位销售价格 |
| unit_cost | 单位成本 |

---

## inventory

按仓库和产品记录的当前库存。

| 字段 | 含义 |
|---|---|
| warehouse_id | 仓库编号 |
| product_id | 产品编号 |
| stock_qty | 当前库存数量 |
| safety_stock | 安全库存 |
| last_updated | 库存快照日期 |

---

## suppliers

供应商主数据。

| 字段 | 含义 |
|---|---|
| supplier_id | 供应商编号 |
| supplier_name | 供应商名称 |
| country | 供应商所在国家 |
| standard_lead_time_days | 标准交期天数 |

---

## sales_orders

客户销售订单。

| 字段 | 含义 |
|---|---|
| order_id | 销售订单编号 |
| customer_region | 客户所在区域 |
| product_id | 产品编号 |
| order_qty | 订单数量 |
| order_date | 下单日期 |
| expected_delivery_date | 计划交付日期 |
| actual_delivery_date | 实际交付日期 |
| status | 订单状态 |

---

## purchase_orders

向供应商下达的采购订单。

| 字段 | 含义 |
|---|---|
| po_id | 采购订单编号 |
| supplier_id | 供应商编号 |
| product_id | 产品编号 |
| order_qty | 采购数量 |
| order_date | 采购下单日期 |
| expected_delivery_date | 计划到货日期 |
| actual_delivery_date | 实际到货日期 |
| status | 采购订单状态 |
