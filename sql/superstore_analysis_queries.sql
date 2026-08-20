-- ==============================================================================
-- SuperStore Sales Analytics — Production SQL Query Showcase
-- Author: Bharat Sharma
-- Purpose: In-depth commercial analysis, KPI calculation, Pareto 80/20,
--          regional loss auditing, and cohort trends for SuperStore Dataset.
-- ==============================================================================

-- ------------------------------------------------------------------------------
-- 1. Executive Summary KPIs: Total Sales, Total Profit, Margin, Order Volume
-- ------------------------------------------------------------------------------
SELECT 
    COUNT(DISTINCT `Order ID`) AS Total_Unique_Orders,
    COUNT(*) AS Total_Line_Items,
    ROUND(SUM(`Sales`), 2) AS Total_Sales_USD,
    ROUND(SUM(`Profit`), 2) AS Total_Profit_USD,
    SUM(`Quantity`) AS Total_Units_Sold,
    ROUND((SUM(`Profit`) / SUM(`Sales`)) * 100, 2) AS Overall_Profit_Margin_Pct,
    ROUND(AVG(DATEDIFF(STR_TO_DATE(`Ship Date`, '%d-%m-%Y'), STR_TO_DATE(`Order Date`, '%d-%m-%Y'))), 2) AS Avg_Delivery_Days
FROM superstore_sales;

-- ------------------------------------------------------------------------------
-- 2. Year-over-Year (YoY) Sales & Profit Growth
-- ------------------------------------------------------------------------------
WITH YearlyMetrics AS (
    SELECT 
        YEAR(STR_TO_DATE(`Order Date`, '%d-%m-%Y')) AS Order_Year,
        COUNT(DISTINCT `Order ID`) AS Total_Orders,
        ROUND(SUM(`Sales`), 2) AS Total_Sales,
        ROUND(SUM(`Profit`), 2) AS Total_Profit
    FROM superstore_sales
    GROUP BY YEAR(STR_TO_DATE(`Order Date`, '%d-%m-%Y'))
)
SELECT 
    Order_Year,
    Total_Orders,
    Total_Sales,
    LAG(Total_Sales, 1) OVER (ORDER BY Order_Year) AS Prev_Year_Sales,
    ROUND(((Total_Sales - LAG(Total_Sales, 1) OVER (ORDER BY Order_Year)) / LAG(Total_Sales, 1) OVER (ORDER BY Order_Year)) * 100, 2) AS Sales_YoY_Growth_Pct,
    Total_Profit,
    LAG(Total_Profit, 1) OVER (ORDER BY Order_Year) AS Prev_Year_Profit,
    ROUND(((Total_Profit - LAG(Total_Profit, 1) OVER (ORDER BY Order_Year)) / LAG(Total_Profit, 1) OVER (ORDER BY Order_Year)) * 100, 2) AS Profit_YoY_Growth_Pct,
    ROUND((Total_Profit / Total_Sales) * 100, 2) AS Profit_Margin_Pct
FROM YearlyMetrics;

-- ------------------------------------------------------------------------------
-- 3. Category & Sub-Category Profitability Matrix & Margin Ranking
-- ------------------------------------------------------------------------------
SELECT 
    `Category`,
    `Sub-Category`,
    SUM(`Quantity`) AS Units_Sold,
    ROUND(SUM(`Sales`), 2) AS Total_Sales,
    ROUND(SUM(`Profit`), 2) AS Total_Profit,
    ROUND((SUM(`Profit`) / SUM(`Sales`)) * 100, 2) AS Margin_Pct,
    DENSE_RANK() OVER (PARTITION BY `Category` ORDER BY SUM(`Profit`) DESC) AS Profit_Rank_Within_Category,
    CASE 
        WHEN SUM(`Profit`) < 0 THEN 'Loss Maker - Immediate Action'
        WHEN (SUM(`Profit`) / SUM(`Sales`)) >= 0.20 THEN 'High Margin Star'
        ELSE 'Moderate Contributor'
    END AS Product_Health_Status
FROM superstore_sales
GROUP BY `Category`, `Sub-Category`
ORDER BY Total_Profit DESC;

-- ------------------------------------------------------------------------------
-- 4. Regional Loss Audit: Identify Loss-Making States & Total Financial Drain
-- ------------------------------------------------------------------------------
SELECT 
    `Region`,
    `State`,
    COUNT(*) AS Total_Orders,
    ROUND(SUM(`Sales`), 2) AS Total_Sales,
    ROUND(SUM(`Profit`), 2) AS Net_Profit,
    ROUND((SUM(`Profit`) / SUM(`Sales`)) * 100, 2) AS Profit_Margin_Pct,
    ROUND(SUM(CASE WHEN `Profit` < 0 THEN `Profit` ELSE 0 END), 2) AS Gross_Loss_Amount,
    COUNT(CASE WHEN `Profit` < 0 THEN 1 END) AS Unprofitable_Transactions_Count
FROM superstore_sales
GROUP BY `Region`, `State`
HAVING Net_Profit < 0
ORDER BY Net_Profit ASC;

-- ------------------------------------------------------------------------------
-- 5. Customer Pareto Analysis (80/20 Rule) using Cumulative Window Functions
-- ------------------------------------------------------------------------------
WITH CustomerRevenue AS (
    SELECT 
        `Customer ID`,
        `Customer Name`,
        `Segment`,
        ROUND(SUM(`Sales`), 2) AS Customer_Total_Spend,
        ROUND(SUM(`Profit`), 2) AS Customer_Total_Profit,
        COUNT(DISTINCT `Order ID`) AS Order_Frequency
    FROM superstore_sales
    GROUP BY `Customer ID`, `Customer Name`, `Segment`
),
CustomerRunningTotal AS (
    SELECT 
        `Customer ID`,
        `Customer Name`,
        `Segment`,
        Customer_Total_Spend,
        Customer_Total_Profit,
        Order_Frequency,
        SUM(Customer_Total_Spend) OVER (ORDER BY Customer_Total_Spend DESC) AS Cumulative_Sales,
        SUM(Customer_Total_Spend) OVER () AS Overall_Total_Sales
    FROM CustomerRevenue
)
SELECT 
    `Customer ID`,
    `Customer Name`,
    `Segment`,
    Customer_Total_Spend,
    Customer_Total_Profit,
    Order_Frequency,
    ROUND((Cumulative_Sales / Overall_Total_Sales) * 100, 2) AS Cumulative_Sales_Pct,
    CASE 
        WHEN (Cumulative_Sales / Overall_Total_Sales) <= 0.80 THEN 'Top 80% Revenue Contributor (Tier 1)'
        ELSE 'Long Tail Customer (Tier 2)'
    END AS Customer_Pareto_Class
FROM CustomerRunningTotal
LIMIT 20;

-- ------------------------------------------------------------------------------
-- 6. Fulfillment Speed vs. Shipping Mode Analysis
-- ------------------------------------------------------------------------------
SELECT 
    `Ship Mode`,
    COUNT(*) AS Total_Shipments,
    ROUND(SUM(`Sales`), 2) AS Total_Sales,
    ROUND(SUM(`Profit`), 2) AS Total_Profit,
    ROUND(AVG(DATEDIFF(STR_TO_DATE(`Ship Date`, '%d-%m-%Y'), STR_TO_DATE(`Order Date`, '%d-%m-%Y'))), 2) AS Avg_Shipping_Duration_Days,
    MIN(DATEDIFF(STR_TO_DATE(`Ship Date`, '%d-%m-%Y'), STR_TO_DATE(`Order Date`, '%d-%m-%Y'))) AS Min_Days,
    MAX(DATEDIFF(STR_TO_DATE(`Ship Date`, '%d-%m-%Y'), STR_TO_DATE(`Order Date`, '%d-%m-%Y'))) AS Max_Days
FROM superstore_sales
GROUP BY `Ship Mode`
ORDER BY Total_Shipments DESC;

-- ------------------------------------------------------------------------------
-- 7. Payment Mode Breakdown & Average Transaction Size
-- ------------------------------------------------------------------------------
SELECT 
    `Payment Mode`,
    COUNT(*) AS Transaction_Count,
    ROUND(SUM(`Sales`), 2) AS Total_Sales,
    ROUND((SUM(`Sales`) / (SELECT SUM(`Sales`) FROM superstore_sales)) * 100, 2) AS Sales_Share_Pct,
    ROUND(SUM(`Profit`), 2) AS Total_Profit,
    ROUND(AVG(`Sales`), 2) AS Avg_Transaction_Value
FROM superstore_sales
GROUP BY `Payment Mode`
ORDER BY Total_Sales DESC;
