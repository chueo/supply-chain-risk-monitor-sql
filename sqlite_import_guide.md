# SQLite 导入说明

本项目的 SQL 按 SQLite 写。

## 手动导入

进入项目目录后运行：

```bash
sqlite3 supply_chain.db
```

在 SQLite 中执行：

```sql
.read schema.sql
.mode csv
.headers on
.import --skip 1 datasets/products.csv products
.import --skip 1 datasets/inventory.csv inventory
.import --skip 1 datasets/suppliers.csv suppliers
.import --skip 1 datasets/sales_orders.csv sales_orders
.import --skip 1 datasets/purchase_orders.csv purchase_orders
.read sql/01_inventory_shortage_analysis.sql
```

退出 SQLite：

```sql
.quit
```

## 运行单个 SQL 文件

导入数据后，可以在命令行运行：

```bash
sqlite3 supply_chain.db < sql/06_executive_summary.sql
```
