# Supply Chain Risk Monitor with SQL

这是一个用 SQL 做供应链风险监控的小项目。

项目关注四类常见问题：库存是否偏低、订单是否延迟、供应商交付是否稳定、哪些产品需求较高。SQL 写法尽量保持清楚，方便读者直接运行，也方便后续替换成更大的公开数据集。

---

## 项目内容

供应链团队通常需要先知道哪里有风险，再决定要不要补货、催交、调整计划。这个项目围绕几个基础但实用的问题展开：

- 哪些产品低于安全库存
- 哪些高销量产品库存不足
- 哪些客户订单晚于计划交付
- 哪些供应商准时交付率较低
- 哪些产品贡献了主要销售额

`06_executive_summary.sql` 会把几个核心指标放在一起，形成一个简短的运营概览。

---

## 数据与许可证

仓库里的 `datasets/` 放了一组小样例数据，可以直接用来跑 SQL。

这组样例数据由本仓库生成，采用 `CC0-1.0`。也就是说，你可以自由复制、修改和使用。具体说明见 `DATA_LICENSE.md`。

如果要做更完整的版本，可以把数据换成 DataCo Smart Supply Chain。Kaggle 页面显示该数据集为 `CC0: Public Domain`。其他可参考的数据源写在 `data_sources.md`。

---

## 文件结构

```text
supply-chain-risk-monitor-sql/
├── README.md
├── LICENSE
├── DATA_LICENSE.md
├── schema.sql
├── data_dictionary.md
├── data_sources.md
├── sqlite_import_guide.md
├── datasets/
│   ├── products.csv
│   ├── inventory.csv
│   ├── suppliers.csv
│   ├── sales_orders.csv
│   └── purchase_orders.csv
├── sql/
│   ├── 01_inventory_shortage_analysis.sql
│   ├── 02_high_sales_low_stock_analysis.sql
│   ├── 03_order_delay_analysis.sql
│   ├── 04_supplier_on_time_performance.sql
│   ├── 05_product_sales_ranking.sql
│   └── 06_executive_summary.sql
└── reports/
    └── executive_summary.md
```

---

## SQL 分析模块

| 文件 | 解决的问题 | 用到的 SQL |
|---|---|---|
| `01_inventory_shortage_analysis.sql` | 找出低于安全库存的产品 | `JOIN`, `WHERE`, 计算字段 |
| `02_high_sales_low_stock_analysis.sql` | 找出销量高但库存不足的产品 | CTE, `GROUP BY`, `WHERE` |
| `03_order_delay_analysis.sql` | 找出晚于计划交付的客户订单 | 日期比较, `JOIN` |
| `04_supplier_on_time_performance.sql` | 比较供应商准时交付率 | `CASE WHEN`, `GROUP BY` |
| `05_product_sales_ranking.sql` | 按销售额给产品排序 | `SUM`, `GROUP BY`, `ORDER BY` |
| `06_executive_summary.sql` | 汇总主要供应链风险指标 | 条件聚合, 汇总查询 |

---

## 指标定义

| 指标 | 定义 |
|---|---|
| 低库存 | `stock_qty < safety_stock` |
| 库存缺口 | `safety_stock - stock_qty` |
| 订单延迟率 | 延迟交付的客户订单数 / 客户订单总数 |
| 供应商准时率 | 准时到货的采购订单数 / 采购订单总数 |
| 销售额 | `order_qty * unit_price` |
| 高销量低库存产品 | 销量较高，且总库存低于总安全库存的产品 |

---

## 运行方式

SQL 按 SQLite 写。进入项目目录后运行：

```bash
sqlite3 supply_chain.db
```

在 SQLite 里执行：

```sql
.read schema.sql
.mode csv
.headers on
.import --skip 1 datasets/products.csv products
.import --skip 1 datasets/inventory.csv inventory
.import --skip 1 datasets/suppliers.csv suppliers
.import --skip 1 datasets/sales_orders.csv sales_orders
.import --skip 1 datasets/purchase_orders.csv purchase_orders
.read sql/06_executive_summary.sql
```

更详细的导入步骤见 `sqlite_import_guide.md`。

---

## 设计说明

这个项目先把问题拆小：每个 SQL 文件只回答一个业务问题。这样读者可以单独看某个分析，也可以从最后的汇总文件看到整体风险。

`02_high_sales_low_stock_analysis.sql` 里先分别汇总销量和库存，再把结果连起来。这样可以避免一个产品有多笔销售订单时，库存数量被重复计算。
