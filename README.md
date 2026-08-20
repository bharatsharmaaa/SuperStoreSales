# 📊 SuperStore Commercial Sales & Profitability Analytics Dashboard

[![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)](https://powerbi.microsoft.com/)
[![DAX](https://img.shields.io/badge/DAX-Data_Analysis_Expressions-orange?style=for-the-badge)](https://learn.microsoft.com/en-us/dax/)
[![Power Query](https://img.shields.io/badge/Power_Query-ETL_Pipeline-blue?style=for-the-badge)](https://powerbi.microsoft.com/)
[![SQL](https://img.shields.io/badge/SQL-Analytics_&_Window_Functions-336791?style=for-the-badge&logo=mysql&logoColor=white)](sql/superstore_analysis_queries.sql)
[![Python](https://img.shields.io/badge/Python-3.x_EDA-3776AB?style=for-the-badge&logo=python&logoColor=white)](scripts/data_analysis.py)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)](LICENSE)

An end-to-end commercial business intelligence and data analytics project developed using **Microsoft Power BI, DAX, SQL, and Python**. This project transforms raw e-commerce retail data across **5,901 transactions ($1.565M revenue)** into executive-ready dashboards, identifying critical margin leaks, fulfillment bottlenecks, and actionable revenue growth strategies.

---

## 📌 Executive Summary & Key Highlights

```
+------------------------------------------------------------------------------------+
|                         SUPERSTORE EXECUTIVE KPI SUMMARY                           |
+------------------------------------------------------------------------------------+
| 💰 Total Revenue       : $1,565,804.32      | 📈 YoY Sales Growth : +77.3% (2019-20) |
| 💵 Net Profit          : $175,262.11        | 📉 Profit Margin    : 11.19%           |
| 📦 Total Units Sold    : 22,317 Units       | 🚚 Avg Delivery Time: 3.93 Days        |
| 🛒 Total Unique Orders : 5,901 Orders       | ⚠️ Profit Drain Loss : -$91,709.73      |
+------------------------------------------------------------------------------------+
```

### 🔍 Core Findings:
1. **Aggressive Revenue Expansion vs. Margin Contraction**: Top-line revenue surged **+77.3% YoY** from \$564.7K in 2019 to \$1.001M in 2020. However, net profit margin contracted by **5.16 percentage points** (from 14.49% down to 9.33%) due to heavy discounting and rising fulfillment expenses.
2. **Category Profit Polarization**: **Technology** generated **\$90.5K in profit** with an industry-leading **19.22% margin** (Copiers alone yielded 71.6% margin). Conversely, **Furniture** achieved only **2.22% margin**, heavily dragged down by **Tables (-\$11,091.64 loss)**.
3. **Severe Geographic Profit Leakage**: While **California (+\$49.4K)** and **New York (+\$41.0K)** drove record profitability, 5 central and eastern states—led by **Texas (-\$14.1K)** and **Illinois (-\$9.6K)**—eroded **-\$47.1K** in bottom-line profits.
4. **Payment Channel Exposure**: **Cash on Delivery (COD)** accounts for **42.6% of sales (\$667.4K)** across 2,453 orders, presenting heightened return and operational transit risks.

---

## 🖥️ Dashboard Architecture & Visual Walkthrough

The interactive Power BI report (`Power Bi project Final Project.pbix`) is structured into two core analytical modules:

```
┌────────────────────────────────────────────────────────────────────────────────────────┐
│                        PAGE 1: SALES & PROFIT EXECUTIVE OVERVIEW                       │
├────────────────────────────────────────────────────────────────────────────────────────┤
│ [ Slicer: Region (Central | East | South | West) ]                                    │
│                                                                                        │
│ ┌───────────────┐ ┌───────────────┐ ┌───────────────┐ ┌───────────────┐               │
│ │ Total Sales   │ │ Total Quantity│ │ Total Profit  │ │ Avg Delivery  │               │
│ │   $1.57M      │ │     22.3K     │ │    $175.3K    │ │   3.93 Days   │               │
│ └───────────────┘ └───────────────┘ └───────────────┘ └───────────────┘               │
│                                                                                        │
│ ┌───────────────────────────┐ ┌───────────────────────────┐ ┌────────────────────────┐ │
│ │ Sales by Category         │ │ Sales by Ship Mode        │ │ Sales by Sub-Category  │ │
│ │ (Office / Tech / Furn)    │ │ (Standard/Second/First/SD)│ │ (Phones, Chairs, etc.) │ │
│ └───────────────────────────┘ └───────────────────────────┘ └────────────────────────┘ │
│                                                                                        │
│ ┌───────────────────────────┐ ┌───────────────────────────┐ ┌────────────────────────┐ │
│ │ Monthly Sales by Year     │ │ Monthly Profit by Year    │ │ Geographic Map         │ │
│ │ (2019 vs 2020 Area Trend) │ │ (Profit Seasonality)      │ │ (Sales & Profit by St) │ │
│ └───────────────────────────┘ └───────────────────────────┘ └────────────────────────┘ │
│                                                                                        │
│ ┌───────────────────────────────────────────┐ ┌──────────────────────────────────────┐ │
│ │ Sales by Customer Segment (Donut)         │ │ Sales by Payment Mode (Donut)        │ │
│ │ (Consumer 48.1% | Corporate | Home Off)   │ │ (COD 42.6% | Online 35.4% | Cards)   │ │
│ └───────────────────────────────────────────┘ └──────────────────────────────────────┘ │
└────────────────────────────────────────────────────────────────────────────────────────┘
```

### Page Breakdown:
- **Page 1 — Commercial Sales & Profit Executive Dashboard**:
  - **Dynamic Regional Slicing**: Slices data across Central, East, South, and West territories.
  - **KPI Scorecards**: Instant visibility into Revenue, Units Shipped, Net Profit, and Transit Speed.
  - **Category & Sub-Category Performance**: Clustered bar charts identifying top-revenue product lines.
  - **Time Series Area Charts**: Multi-year monthly seasonality curves tracking Q4 revenue peaks.
  - **Payment & Customer Segmentation**: Donut distributions segmenting B2B vs. B2C channels and payment instruments.
  - **Geospatial Bubble Map**: State-level visualization plotting sales volume against profit margins.
- **Page 2 — Predictive Forecasting & State Breakdown**:
  - **Time Series Trend Lines**: Quarterly and monthly run-rate velocity charts.
  - **Sales by State Matrix**: Granular ranking of sales volumes across all 50 states.

---

## 📈 Deep-Dive Business Insights

### 1. Product Portfolio Matrix: The Stars vs. The Drainers

| Sub-Category | Category | Sales ($) | Profit ($) | Profit Margin % | Business Action |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Copiers** | Technology | $59,735.80 | **+$42,774.58** | **71.60%** | ⭐ **Star SKU**: Expand B2B marketing & warranty plans |
| **Accessories** | Technology | $122,301.09 | **+$25,336.65** | **20.72%** | ⭐ **High Margin**: Bundle with Laptops and Desktops |
| **Phones** | Technology | $196,563.55 | **+$22,308.92** | **11.35%** | 🚀 **Volume Driver**: Core revenue backbone |
| **Paper** | Office Supplies | $99,453.61 | **+$21,112.38** | **21.23%** | 📦 **Cash Cow**: High repeat purchase frequency |
| **Bookcases** | Furniture | $57,577.69 | **-$342.89** | **-0.60%** | ⚠️ **Underperformer**: Review supplier manufacturing costs |
| **Supplies** | Office Supplies | $36,720.99 | **-$1,654.28** | **-4.51%** | ⚠️ **Loss Maker**: Adjust pricing catalog |
| **Tables** | Furniture | $119,293.74 | **-$11,091.64** | **-9.30%** | 🚨 **Severe Drain**: Restructure logistics / Add shipping surcharge |

### 2. Regional & State-Level Profitability Variance

```
Top 5 Profitable States:
🟢 California : $335,190.26 Sales | +$49,372.17 Profit (14.7% margin)
🟢 New York   : $186,748.10 Sales | +$41,012.02 Profit (22.0% margin)
🟢 Washington : $92,975.18  Sales | +$21,466.66 Profit (23.1% margin)
🟢 Michigan   : $48,504.68  Sales | +$17,480.28 Profit (36.0% margin)
🟢 Indiana    : $32,039.23  Sales | +$15,524.66 Profit (48.5% margin)

Top 5 Unprofitable States (Loss Drain):
🔴 Texas      : $116,261.93 Sales | -$14,078.16 Loss (-12.1% margin)
🔴 Illinois   : $64,224.33  Sales | -$9,554.65  Loss (-14.9% margin)
🔴 Ohio       : $68,194.86  Sales | -$9,339.42  Loss (-13.7% margin)
🔴 Penn       : $82,354.95  Sales | -$9,297.80  Loss (-11.3% margin)
🔴 Colorado   : $29,249.06  Sales | -$5,825.59  Loss (-19.9% margin)
```

### 3. Fulfillment Velocity & Logistics Distribution
- **Standard Class**: 58.3% of revenue (\$912.4K) — 4.9 days delivery average.
- **Second Class**: 20.1% of revenue (\$314.5K) — 3.2 days delivery average.
- **First Class**: 15.5% of revenue (\$242.9K) — 2.1 days delivery average.
- **Same Day**: 6.1% of revenue (\$95.9K) — Same-day fulfillment (0.0 days).

---

## 🎯 Strategic Business Recommendations (Action Plan)

1. **Eliminate Furniture Freight Leakage**: Implement distance-tiered freight surcharges on oversized items (Tables & Bookcases) or enforce minimum order thresholds (\$500+) to reverse the **-\$11.4K drag**.
2. **Cap Promotional Discounts in Central States**: Set a strict **15% discount limit** in Texas, Illinois, Ohio, and Pennsylvania, projected to recover over **+\$25,000 in net profit**.
3. **Double-Down on High-Margin B2B Tech Packages**: Create corporate office hardware bundles featuring Copiers (71.6% margin) and Accessories (20.7% margin) for Corporate and Home Office segments.
4. **Shift COD Customers to Digital Prepayment**: Introduce a 2% checkout incentive for Card and Online payments to lower COD operational friction, cash handling fees, and return rates.
5. **Implement Real-Time DAX Alerts**: Deploy automated threshold indicators in Power BI to alert regional managers when order-level margins fall below 5%.

---

## 🧮 DAX Measures Library Sample

Below is a sample of production DAX measures implemented in this project. For the full catalog, see [`docs/dax_measures.md`](docs/dax_measures.md).

```dax
// 1. Core Gross Revenue
Total Sales = SUM(SuperStore_Sales_Dataset[Sales])

// 2. Net Profit Margin %
Profit Margin % = 
DIVIDE(
    [Total Profit], 
    [Total Sales], 
    0
)

// 3. Year-over-Year Sales Growth %
Sales YoY Growth % = 
VAR CurrentSales = [Total Sales]
VAR PreviousSales = CALCULATE([Total Sales], SAMEPERIODLASTYEAR('SuperStore_Sales_Dataset'[Order Date]))
RETURN
    DIVIDE(CurrentSales - PreviousSales, PreviousSales, 0)

// 4. Unprofitable Order Leakage Monitor
Loss Making Orders Count = 
CALCULATE(
    COUNTROWS(SuperStore_Sales_Dataset),
    SuperStore_Sales_Dataset[Profit] < 0
)
```

---

## 📂 Repository Structure

```
SuperStoreSales/
├── README.md                      # Flagship project documentation & executive showcase
├── LICENSE                        # MIT Open Source License
├── .gitignore                     # Git hygiene for Power BI, Python & OS temporary files
├── SuperStore_Sales_Dataset.csv   # Source dataset (5,901 records, 2019-2020)
├── Power Bi project Final Project.pbix # Complete Power BI report with interactive visuals
│
├── docs/
│   ├── data_dictionary.md         # Field definitions, data types, constraints & ETL log
│   ├── business_insights_report.md# Full strategic business memo & profitability audit
│   └── dax_measures.md            # Complete DAX formulas reference catalog
│
├── sql/
│   └── superstore_analysis_queries.sql # Advanced SQL queries (CTEs, Window Functions, Pareto)
│
└── scripts/
    └── data_analysis.py           # Automated Python EDA & metric generation CLI script
```

---

## 🚀 How to Replicate & Run Locally

### 1. Power BI Report Setup
1. Clone this repository to your local machine:
   ```bash
   git clone https://github.com/bharatsharmaaa/SuperStoreSales.git
   ```
2. Open `Power Bi project Final Project.pbix` in [Microsoft Power BI Desktop](https://powerbi.microsoft.com/desktop/).
3. If prompted to refresh data sources, point the file path to `SuperStore_Sales_Dataset.csv` in your local directory.

### 2. Run Automated Python Analytics Script
To run the automated exploratory analysis script in terminal:
```bash
python scripts/data_analysis.py SuperStore_Sales_Dataset.csv
```

### 3. Run SQL Showcase Queries
Import `SuperStore_Sales_Dataset.csv` into MySQL, PostgreSQL, or SQL Server, and execute [`sql/superstore_analysis_queries.sql`](sql/superstore_analysis_queries.sql).

---

## 👨‍💻 Author & Contact

**Bharat Sharma** — *Aspiring Data Analyst / BI Developer*

- 💼 **LinkedIn**: [Connect with Bharat](https://linkedin.com) *(Update with your URL)*
- 🌐 **Portfolio**: [GitHub Profile](https://github.com/bharatsharmaaa)
- 📧 **Email**: `bharat.analytics@example.com` *(Update with your email)*

---

*⭐ If you found this project insightful or useful for your analytics workflows, please feel free to give this repository a star!*
