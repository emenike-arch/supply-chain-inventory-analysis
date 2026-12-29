-- Step 1: Create Supply Chain table with distinct column names
CREATE TABLE supply_chain (
    product_type VARCHAR(50),
    sku VARCHAR(20),
    price NUMERIC(10, 2),
    availability INT,
    products_sold INT,
    revenue_generated NUMERIC(12, 2),
    customer_demographics VARCHAR(30),
    stock_levels INT,
    customer_lead_times INT,
    order_quantities INT,
    shipping_times INT,
    shipping_carriers VARCHAR(30),
    shipping_costs NUMERIC(10, 2),
    supplier_name VARCHAR(50),
    location VARCHAR(50),
    supplier_lead_time INT,
    production_volumes INT,
    manufacturing_lead_time INT,
    manufacturing_costs NUMERIC(10, 2),
    inspection_results VARCHAR(20),
    defect_rates NUMERIC(10, 4),
    transportation_modes VARCHAR(20),
    routes VARCHAR(20),
    total_costs NUMERIC(10, 2)
);

---- Milestone 2: Sanity check total SKUs, total revenue, and stockouts
SELECT 
    COUNT(*) AS total_rows,
    COUNT(DISTINCT sku) AS unique_skus,
    ROUND(SUM(revenue_generated), 2) AS total_revenue,
    SUM(CASE WHEN stock_levels = 0 THEN 1 ELSE 0 END) AS zero_stock_skus
FROM supply_chain;

--Which Product Category Drives Revenue vs. Inventory Risk?
-- Query 1: Revenue, Sales Volume, Stock Levels & Defect Rates by Product Type
SELECT 
    product_type,
    COUNT(sku) AS sku_count,
    SUM(products_sold) AS total_units_sold,
    ROUND(SUM(revenue_generated), 2) AS total_revenue,
    ROUND(AVG(stock_levels), 1) AS avg_stock_remaining,
    ROUND(AVG(defect_rates), 2) AS avg_defect_rate_pct
FROM supply_chain
GROUP BY product_type
ORDER BY total_revenue DESC;


-- Query 2: Shipping Carrier Bottlenecks (Delivery Speed & Cost)
SELECT 
    shipping_carriers,
    COUNT(sku) AS shipments_handled,
    ROUND(AVG(shipping_times), 1) AS avg_shipping_days,
    ROUND(SUM(shipping_costs), 2) AS total_shipping_spend,
    ROUND(AVG(shipping_costs), 2) AS avg_cost_per_shipment
FROM supply_chain
GROUP BY shipping_carriers
ORDER BY avg_shipping_days DESC;

-- Query 3: Top 10 Stockout-Risk SKUs (High Sales vs. Critically Low Stock)
SELECT 
    sku,
    product_type,
    products_sold,
    stock_levels,
    supplier_name,
    supplier_lead_time,
    ROUND(revenue_generated, 2) AS revenue_generated
FROM supply_chain
WHERE stock_levels <= 10
ORDER BY products_sold DESC
LIMIT 10;

