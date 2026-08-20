# SuperStore Sales — DAX Measures & Calculations Reference Library

This document contains the complete catalog of **Data Analysis Expressions (DAX)** measures used in the **SuperStore Sales Power BI Project**. All measures follow DAX best practices, including explicit variable declarations (`VAR`/`RETURN`), safe division (`DIVIDE`), and proper formatting.

---

## 1. Core Base & Volume Measures

### Total Sales
Computes the sum of gross revenue across all transactions.
```dax
Total Sales = 
SUM(SuperStore_Sales_Dataset[Sales])
```

### Total Profit
Calculates the aggregate net financial profit across all orders.
```dax
Total Profit = 
SUM(SuperStore_Sales_Dataset[Profit])
```

### Total Quantity Sold
Calculates the total unit count of items shipped.
```dax
Total Quantity = 
SUM(SuperStore_Sales_Dataset[Quantity])
```

### Total Orders Count
Counts unique transactions placed by customers.
```dax
Total Orders = 
DISTINCTCOUNT(SuperStore_Sales_Dataset[Order ID])
```

### Total Line Items
Counts total rows / individual line items ordered.
```dax
Total Transactions = 
COUNTROWS(SuperStore_Sales_Dataset)
```

### Average Order Value (AOV)
Measures the average spend per distinct order.
```dax
Average Order Value = 
DIVIDE(
    [Total Sales], 
    [Total Orders], 
    0
)
```

---

## 2. Profitability & Operational Efficiency Measures

### Profit Margin %
Measures overall business profitability efficiency.
```dax
Profit Margin % = 
DIVIDE(
    [Total Profit], 
    [Total Sales], 
    0
)
```

### Average Delivery Days
Measures the average transit time from order placement to shipment.
```dax
Average Delivery Days = 
AVERAGE(SuperStore_Sales_Dataset[AvgDelivery])
```

### Return Rate %
Calculates the percentage of line items returned by customers.
```dax
Return Rate % = 
VAR TotalReturns = 
    CALCULATE(
        COUNTROWS(SuperStore_Sales_Dataset),
        SuperStore_Sales_Dataset[Returns] = "1" || SuperStore_Sales_Dataset[Returns] = "TRUE"
    )
VAR TotalRecords = COUNTROWS(SuperStore_Sales_Dataset)
RETURN
    DIVIDE(TotalReturns, TotalRecords, 0)
```

### Loss Making Orders Count
Counts orders where profit is negative (leakage monitoring).
```dax
Loss Making Orders Count = 
CALCULATE(
    COUNTROWS(SuperStore_Sales_Dataset),
    SuperStore_Sales_Dataset[Profit] < 0
)
```

### Total Loss Amount
Sum of financial losses across all unprofitable transactions.
```dax
Total Loss Amount = 
CALCULATE(
    SUM(SuperStore_Sales_Dataset[Profit]),
    SuperStore_Sales_Dataset[Profit] < 0
)
```

### Profitability Health Ratio
Percentage of transactions that generate positive profit.
```dax
Profitable Order % = 
VAR ProfitableCount = 
    CALCULATE(
        COUNTROWS(SuperStore_Sales_Dataset),
        SuperStore_Sales_Dataset[Profit] >= 0
    )
VAR TotalCount = COUNTROWS(SuperStore_Sales_Dataset)
RETURN
    DIVIDE(ProfitableCount, TotalCount, 0)
```

---

## 3. Time Intelligence & Growth Measures

### Sales Last Year (LY)
Calculates total sales for the same calendar period in the previous year.
```dax
Sales LY = 
CALCULATE(
    [Total Sales],
    SAMEPERIODLASTYEAR('SuperStore_Sales_Dataset'[Order Date])
)
```

### Sales Year-over-Year (YoY) Growth %
Calculates percentage change in sales relative to the previous year.
```dax
Sales YoY Growth % = 
VAR CurrentSales = [Total Sales]
VAR PreviousSales = [Sales LY]
RETURN
    DIVIDE(CurrentSales - PreviousSales, PreviousSales, 0)
```

### Profit Last Year (LY)
Calculates total profit for the same period in the previous year.
```dax
Profit LY = 
CALCULATE(
    [Total Profit],
    SAMEPERIODLASTYEAR('SuperStore_Sales_Dataset'[Order Date])
)
```

### Profit Year-over-Year (YoY) Growth %
Calculates percentage change in net profit relative to the previous year.
```dax
Profit YoY Growth % = 
VAR CurrentProfit = [Total Profit]
VAR PreviousProfit = [Profit LY]
RETURN
    DIVIDE(CurrentProfit - PreviousProfit, PreviousProfit, 0)
```

### Year-to-Date (YTD) Sales
Accumulates total sales from January 1st to the current filter date.
```dax
YTD Sales = 
TOTALYTD(
    [Total Sales], 
    'SuperStore_Sales_Dataset'[Order Date]
)
```

### Month-to-Date (MTD) Sales
Accumulates sales for the current active month.
```dax
MTD Sales = 
TOTALMTD(
    [Total Sales], 
    'SuperStore_Sales_Dataset'[Order Date]
)
```

---

## 4. Advanced Analytical & Ranking Measures

### Customer Contribution %
Calculates how much a single customer contributes to total store sales.
```dax
Customer Sales Contribution % = 
DIVIDE(
    [Total Sales],
    CALCULATE([Total Sales], ALL(SuperStore_Sales_Dataset[Customer Name])),
    0
)
```

### Category Sales Contribution %
Computes share of total revenue by product category.
```dax
Category Sales % = 
DIVIDE(
    [Total Sales],
    CALCULATE([Total Sales], ALL(SuperStore_Sales_Dataset[Category])),
    0
)
```

### Dynamic Dashboard Header Title
Provides dynamic KPI card / chart title reflecting slicer selection.
```dax
Dynamic Dashboard Title = 
VAR SelectedReg = SELECTEDVALUE(SuperStore_Sales_Dataset[Region], "All Regions")
VAR SelectedYear = SELECTEDVALUE('SuperStore_Sales_Dataset'[Order Date].[Year], "2019-2020")
RETURN
    "SuperStore Performance Dashboard — " & SelectedReg & " (" & SelectedYear & ")"
```
