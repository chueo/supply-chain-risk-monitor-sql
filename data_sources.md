# 数据来源

这个项目分两层数据：

- 仓库自带的小样例数据，用来直接运行 SQL
- 可替换的公开数据集，用来扩展成更完整的供应链分析项目

---

## 仓库自带样例数据

`datasets/` 里的 CSV 是本仓库生成的小样例数据，采用 `CC0-1.0`。具体说明见 `DATA_LICENSE.md`。

这组数据规模很小，主要用于检查 SQL 是否能跑通，以及让读者先看懂表结构和字段关系。

| 文件 | 用途 |
|---|---|
| `products.csv` | 产品主数据 |
| `inventory.csv` | 仓库库存和安全库存 |
| `suppliers.csv` | 供应商主数据 |
| `sales_orders.csv` | 客户订单和交付记录 |
| `purchase_orders.csv` | 采购订单和供应商交付记录 |

---

## 推荐扩展数据源

### DataCo Smart Supply Chain

- 来源：Kaggle, `DataCo SMART SUPPLY CHAIN FOR BIG DATA ANALYSIS`
- Kaggle 页面标注许可证：`CC0: Public Domain`
- 链接：https://www.kaggle.com/datasets/shashwatwork/dataco-smart-supply-chain-for-big-data-analysis

适合扩展这个项目的原因：

- 包含供应链订单和交付数据
- 有产品、销售、配送状态等字段
- 可以分析延迟、履约、产品需求和订单风险
- 能沿用本仓库的分析模块，只需要调整字段映射

---

## 其他公开数据源

### UCI Online Retail II

- 来源：UCI Machine Learning Repository
- UCI 页面标注许可证：`CC BY 4.0`
- 链接：https://archive.ics.uci.edu/dataset/502/online+retail+ii

适合用于：

- 订单分析
- SKU 销售排行
- 国家或地区层面的需求分析

### World Bank Logistics Performance Index

- 来源：World Bank Data Catalog
- World Bank 页面标注许可证：`Creative Commons Attribution 4.0`
- 链接：https://datacatalog.worldbank.org/search/dataset/0038649/logistics-performance-index

适合用于：

- 国家层面的物流表现参考
- 物流基础设施和运输可靠性背景分析
- 给供应链分析加入宏观物流环境说明

---

## 引用建议

如果后续加入外部数据集，建议在仓库里保留：

- 数据源链接
- 许可证
- 下载日期
- 清洗或字段转换说明
