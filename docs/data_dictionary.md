# SuperStore Sales Dataset — Data Dictionary & Schema Documentation

## Overview
This document provides complete technical and business definitions for the **SuperStore Sales Dataset** used in the Power BI dashboard, SQL analytics, and Python EDA pipelines.

---

## Dataset Summary
- **Source File**: `SuperStore_Sales_Dataset.csv`
- **Total Records**: 5,901 rows
- **Total Columns**: 23 columns
- **Time Period Covered**: January 2019 – December 2020
- **Geographical Scope**: United States (49 States & District of Columbia)
- **Granularity**: Line-item transaction level (one row per product per order)

---

## Detailed Data Dictionary

| Column Name in CSV | Cleaned Field Name | Data Type | Power BI Type | Description | Example Values | Business Rules & Notes |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `Row ID+O6G3A1:R6` | `Row ID` | Integer | Whole Number | Sequential line-item record identifier. | `1`, `4918`, `8604` | Contains artifact header text in raw CSV; cleaned during ETL. |
| `Order ID` | `Order ID` | String | Text | Unique transaction identifier. | `CA-2019-160304`, `US-2020-116365` | Prefix indicates country/channel (`CA-`, `US-`). Multiple rows can share one Order ID. |
| `Order Date` | `Order Date` | Date (dd-MM-yyyy) | Date | Date when the purchase was made. | `01-01-2019`, `15-08-2020` | Converted to standard DateTime in Power Query and Python. |
| `Ship Date` | `Ship Date` | Date (dd-MM-yyyy) | Date | Date when the order was dispatched from warehouse. | `07-01-2019`, `18-08-2020` | Must always be $\ge$ `Order Date`. |
| `Ship Mode` | `Ship Mode` | String | Text | Shipping class selected by customer. | `Standard Class`, `Second Class`, `First Class`, `Same Day` | Governs transit speed and logistics handling priority. |
| `Customer ID` | `Customer ID` | String | Text | Unique identifier for each customer. | `BM-11575`, `LR-16915`, `AJ-10795` | Format: initials + 5-digit number. Used for cohort and repeat analysis. |
| `Customer Name` | `Customer Name` | String | Text | Full name of the purchasing customer. | `Brendan Murry`, `Lena Radford` | Used for customer segmentation & top-tier relationship management. |
| `Segment` | `Segment` | String | Text | Market classification of the customer. | `Consumer`, `Corporate`, `Home Office` | High-level customer division for marketing analysis. |
| `Country` | `Country` | String | Text | Country of delivery. | `United States` | All records represent US operations. |
| `City` | `City` | String | Text | Destination city for the order. | `Gaithersburg`, `Los Angeles`, `San Antonio` | 531 unique US cities represented. |
| `State` | `State` | String | Text | Destination state for the order. | `Maryland`, `California`, `Texas`, `New York` | Primary geographic dimension for state-level profitability maps. |
| `Region` | `Region` | String | Text | Operational geographic sales territory. | `East`, `West`, `Central`, `South` | Used as the primary dashboard slicer. |
| `Product ID` | `Product ID` | String | Text | Stock Keeping Unit (SKU) identifier. | `FUR-BO-10004709`, `TEC-PH-10000455` | Format: Category prefix + Sub-category prefix + 8-digit unique code. |
| `Category` | `Category` | String | Text | Top-level product categorization. | `Furniture`, `Office Supplies`, `Technology` | Primary merchandise division. |
| `Sub-Category` | `Sub-Category` | String | Text | Specific product department classification. | `Phones`, `Chairs`, `Binders`, `Tables`, `Copiers` | 17 unique sub-categories. |
| `Product Name` | `Product Name` | String | Text | Full commercial title of the item. | `Bush Westfield Collection Bookcases`, `GE 30522EE2` | Descriptive label for product-level drilldown. |
| `Sales` | `Sales` | Decimal | Fixed Decimal / Currency | Total monetary transaction value (USD). | `73.94`, `1592.85`, `231.98` | Gross revenue generated before deductions. |
| `Quantity` | `Quantity` | Integer | Whole Number | Units of product purchased. | `1`, `3`, `5`, `7` | Used to compute unit price and volume trends. |
| `Profit` | `Profit` | Decimal | Fixed Decimal / Currency | Net financial return on the transaction (USD). | `28.2668`, `-5.264`, `-80.178` | Negative values denote unprofitable / loss-making transactions. |
| `Returns` | `Returns` | String / Binary | Integer / Binary | Indicates if the order was returned by customer. | `#N/A` (No Return), `1` (Returned) | In Power Query: `#N/A` replaced with `0`, `1` kept as `1`. |
| `Payment Mode` | `Payment Mode` | String | Text | Payment channel used by customer. | `COD`, `Online`, `Cards` | COD = Cash on Delivery, Online = Net Banking/UPI, Cards = Debit/Credit. |
| `ind1` | `ind1` | Null / Auxiliary | Text / Removed | Legacy auxiliary column. | Empty / Null | Dropped during ETL pipeline. |
| `ind2` | `ind2` | Null / Auxiliary | Text / Removed | Legacy auxiliary column. | Empty / Null | Dropped during ETL pipeline. |

---

## Derived / Calculated Fields (DAX & ETL)

| Derived Column / Measure | Formula / Calculation | Power BI Data Type | Business Purpose |
| :--- | :--- | :--- | :--- |
| `AvgDelivery` (Delivery Days) | `DATEDIFF('Order Date', 'Ship Date', DAY)` | Integer (Days) | Quantifies logistics fulfillment cycle time. |
| `Profit Margin %` | `DIVIDE([Total Profit], [Total Sales], 0)` | Percentage (2 dec) | Core profitability efficiency metric. |
| `Loss Flag` | `IF([Profit] < 0, 1, 0)` | Binary | Flags unprofitable orders for root cause audit. |
| `Unit Price` | `DIVIDE([Sales], [Quantity], 0)` | Currency | Average revenue per unit sold. |
| `Return Rate %` | `DIVIDE(COUNTROWS(FILTER('Orders', [Returns] = 1)), COUNTROWS('Orders'), 0)` | Percentage | Operational quality indicator. |

---

## Data Cleaning & ETL Transformation Log

1. **Header Normalization**: Renamed raw artifact column `Row ID+O6G3A1:R6` to `Row ID`.
2. **Column Pruning**: Dropped unpopulated auxiliary columns `ind1` and `ind2`.
3. **Date Conversion**: Parsed `Order Date` and `Ship Date` from raw `DD-MM-YYYY` string format into native ISO dates.
4. **Returns Standardization**: Converted `#N/A` strings into `0` (False) and numeric `1` / `TRUE` into `1` (True).
5. **Data Type Casting**: Explicitly cast `Sales` and `Profit` to Decimal Currency, `Quantity` to Integer, and categorical attributes to Text.
