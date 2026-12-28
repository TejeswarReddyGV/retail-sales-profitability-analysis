# Retail Sales & Profitability Analysis (Python, MySQL & Power BI)

An end-to-end data analytics project examining **9,994 retail transactions** (2014–2017) to evaluate sales performance, regional profitability, customer segments, and product-level margins using **Python**, **MySQL**, and **Power BI**.

---

## Project Overview

Retail organisations generate large volumes of transactional data across orders, products, customers, and regions. This project demonstrates a complete analytics workflow—from raw data cleaning and exploratory data analysis (EDA) in Python, to structured KPI querying in MySQL, to interactive executive reporting in Power BI.

### Headline KPIs (2014–2017)

| Metric | Verified Result |
| :--- | ---: |
| **Total Sales** | \$2,297,200.86 |
| **Total Profit** | \$286,397.02 |
| **Aggregate Profit Margin** | 12.47% |
| **Unique Orders** | 5,009 |
| **Unique Customers** | 793 |
| **Quantity Sold** | 37,873 |
| **Average Order Value (AOV)** | \$458.61 |
| **Distinct Products** | 1,850 |

---

## Tech Stack & Workflow

```text
Sample - Superstore.xlsx
        │
        ▼
Python (Pandas, NumPy, Matplotlib, Seaborn)
  • Data inspection, deduplication, type conversion & derived fields
  • Exploratory Data Analysis (EDA)
        │
        ▼
cleaned_superstore.csv (9,994 rows × 24 columns)
        │
        ▼
MySQL Workbench (Database: retail_sales | Table: superstore)
  • Aggregations, rankings, margins, AOV & loss-making SKU queries
        │
        ▼
Power BI Desktop (DAX & Interactive Visuals)
  • Executive Overview Dashboard with Year, Region & Category slicers
```

---

## Dashboard Preview

> *Add your exported Power BI dashboard screenshots into the `Screenshots/` folder to render them below.*

![Superstore Executive Overview Dashboard](Screenshots/powerbi_dashboard_1.png) ![Filtered Dashboard View — 2016, East, Technology](Screenshots/powerbi_dashboard_2.png)

---

## Key Business Insights

1. **Category Performance:** **Technology** leads in both sales (\$836,154.03) and profit (\$145,454.95; 17.40% margin). **Office Supplies** follows closely in margin (17.04%), while **Furniture** generates \$741,999.80 in sales but converts only **2.49%** (\$18,451.27) into profit.
2. **Regional Contribution:** The **West** region leads in sales (\$725,457.82), profit (\$108,418.45), and margin (14.94%), whereas the **Central** region records the lowest margin (7.92%).
3. **Loss-Making Sub-Categories:** Within Furniture, **Tables** (-\$17,725.48) and **Bookcases** (-\$3,472.56) show negative aggregate profit. Across the dataset, **301 distinct products** and **1,871 transaction rows** (18.72%) are unprofitable.
4. **Customer Segments:** **Consumer** is the largest segment by revenue (\$1,161,401.34; 50.56% share), while **Home Office** achieves the highest profit margin (**14.03%**).
5. **High-Volume Loss Risk:** High sales do not guarantee profitability—three of the Top 10 products by sales and the #1 customer by sales (**Sean Miller**, -\$1,980.74 profit) record negative aggregate profit.
6. **Historical Growth:** Annual sales grew from **\$484,247.50** in 2014 to **\$733,215.26** in 2017, with recurring late-year sales peaks in September, November, and December.

---

## Business Recommendations

* **Audit Furniture Pricing & Discounts:** Review SKU-level discounting, freight, and return costs for **Tables** and **Bookcases** before adjusting list prices or assortment.
* **Benchmark Regional Best Practices:** Study the **West** region's product mix and discount discipline to identify strategies transferable to the **Central** and **South** regions.
* **Shift Focus from Revenue to Margin:** Evaluate key-account promotions and high-volume SKUs (e.g., 3D printers, binding systems) on incremental profit rather than top-line sales alone.
* **Protect Core Profit Drivers:** Maintain inventory availability and margin governance across top-performing **Technology** and **Office Supplies** products.

---

## Repository Structure

```text
Retail-Sales-Profitability-Analysis/
│
├── Dataset/
│   └── cleaned_superstore.csv                      # Cleaned dataset (9,994 rows × 24 columns)
├── Python/
│   └── data_analysis.ipynb                         # Data cleaning & exploratory analysis notebook
├── SQL/
│   └── Superstore.sql                              # MySQL queries for KPIs & dimensional analysis
├── PowerBI/
│   └── retail_dashboard.pbix                       # Interactive Power BI dashboard file
├── Report/
│   └── Retail_Sales_Profitability_Report.pdf       # Full analytical project report
├── Screenshots/
│   ├── powerbi_dashboard_1.png                     # Unfiltered executive dashboard view
│   └── powerbi_dashboard_2.png                     # Filtered slicer demonstration
└── README.md                                       # Project documentation
```

---

## How to Reproduce

1. **Python EDA:**
   * Open `Python/data_analysis.ipynb` in Jupyter Notebook or VS Code.
   * Install dependencies: `pip install pandas numpy matplotlib seaborn openpyxl`.
   * Run all cells to inspect, clean, and export `cleaned_superstore.csv`.
2. **MySQL Analysis:**
   * Open MySQL Workbench and create the database `retail_sales`.
   * Import `Dataset/cleaned_superstore.csv` into a table named `superstore`.
   * Execute the queries in `SQL/Superstore.sql` to reproduce all summary tables.
3. **Power BI Dashboard:**
   * Open `PowerBI/retail_dashboard.pbix` in Power BI Desktop.
   * Update the data source path to point to your local `cleaned_superstore.csv` and refresh.

---

## Data Quality Note

During validation, 1,708 rows (17.09%) showed `Ship Date` earlier than `Order Date` due to mixed date formats (`YYYY-MM-DD` and `M/D/YYYY`) in the source Excel file. Shipping lead-time calculations were excluded from this analysis pending source date standardisation; all numeric sales, quantity, and profit totals remain unaffected.

---

## Author

**GV Tejeswar Reddy**\
MBA – Finance(A.I) | VVIT University – Appa School of Business\
*Data Analytics Portfolio Project*