# supply-chain-inventory-analysis
Supply Chain &amp; Inventory Bottleneck Analysis

# Supply Chain & Inventory Bottleneck Analysis
![Supply Chain Executive Dashboard] ((Dashboard) Supply Chain & Inventory Bottleneck Analysis.png)

## 1. Business Problem
A multi-category retail supply chain generating **$577.6K across 100 SKUs** is experiencing operational bottlenecks—losing potential sales on fast-moving products with critically low stock while tying up capital in slower-moving inventory and higher-cost shipping carriers. Leadership needed an end-to-end audit to pinpoint **stockout risks, supplier lead-time delays, quality defects, and carrier inefficiencies**.

## 2. Tools & Skills Used
* **PostgreSQL:** Schema design (resolving duplicate lead-time headers), inventory & revenue aggregation, carrier benchmarking, and stockout filtering (`CASE WHEN`, `GROUP BY`, `AVG`, `ORDER BY`, `LIMIT`).
* **Power BI Desktop:** Executive KPI reporting, carrier speed comparison, and conditional filtering for urgent SKU replenishment.

## 3. Key Findings
* **Category Imbalance (Revenue vs. Stock Risk):** **Skincare is the #1 revenue driver at $241,628.17** (20,731 units sold across 40 SKUs) but carries the **lowest average buffer stock (40.2 units)**, putting it at highest risk of stockouts. Conversely, **Cosmetics generates the lowest revenue ($161,521.27)** while holding the **highest excess stock (58.7 units/SKU)**.
* **Quality Bottleneck:** **Haircare** ranks second in revenue ($174,455.42) but suffers the **highest manufacturing defect rate at 2.48%**, increasing return and rework costs.
* **Shipping Carrier Inefficiency:** **Carrier B** outperforms all competitors as both the **fastest (5.3 days average)** and **cheapest ($5.51/shipment)** carrier across 43 shipments. **Carrier A** is the slowest (**6.1 days**), while **Carrier C** is the most expensive (**$5.60/shipment**).
* **Critical Stockout SKUs:** Several top-selling SKUs are down to single-digit inventory with long supplier replenishment windows—led by **`SKU78` (Haircare: 946 units sold, only 5 left, 25-day lead time from Supplier 5)** and **`SKU47` (Skincare: 910 units sold, only 4 left, 10-day lead time from Supplier 1)**.

## 4. Actionable Recommendations
1. **Trigger Emergency Reorders & Safety Stock Rules:** Immediately replenish `SKU78`, `SKU47`, `SKU58`, and `SKU4`, and set automated reorder alerts at **20 units** for high-velocity Skincare SKUs to absorb 10–25 day supplier lead times.
2. **Rebalance Capital from Cosmetics to Skincare:** Run targeted bundle promotions on slow-moving Cosmetics (`58.7` avg stock) to free up warehouse space and working capital for high-margin Skincare restocks.
3. **Consolidate Volume with Carrier B:** Shift non-urgent shipments away from Carrier A and Carrier C to **Carrier B** to reduce average delivery times by nearly 1 full day while lowering per-shipment spend.
4. **Audit Haircare Manufacturing Quality:** Conduct supplier quality inspections on Haircare production lines to bring the `2.48%` defect rate down to industry targets (<1.5%).
