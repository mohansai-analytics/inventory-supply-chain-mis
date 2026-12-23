# Warehouse replenishment

In 2026-10, months of sales reached 1.33, compared with 1.43 a year earlier. This US benchmark is separate from the synthetic operating case in INR.

![Excel dashboard](Excel.png)

## Management question

Divide end-of-month total business inventories by monthly sales. Compare the result to the published ratio. Never add inventory across months. Compare days of cover with replenishment lead time at SKU level before expanding purchase orders.

## Operating case

Delhi in 2024-03 recorded the largest shortage (packs) at 428.00. Ties show the first occurrence. A hub places an order below 105 packs to restore 230. Receipts occur the next month. Lead days apply only on receipt. Shortage counts unmet demand. Compare closing balances at month end only.


## Downloads

[Project ZIP](Inventory_MIS.zip) · [Benchmark workbook](Review.xlsx) · [Management PDF](Management.pdf) · [File list and SHA-256 checksums](SHA256SUMS.txt)

Extract the ZIP before opening the files. The file list uses paths inside the archive. It includes the original public extracts, cleaned tables, SQL scripts and exported results. The Synthetic folder holds a separate simulated case. Public and simulated records are never joined.

[Simulated operations workbook](Operations.xlsx)

![Simulated operations dashboard](Operations.png)

Power BI sources are provided as PBIP projects inside the ZIP. Power BI Desktop testing and PBIX export remain outstanding. The images above show spreadsheet dashboards.

# Stock coverage

US Census Bureau via FRED, Federal Reserve Bank of St. Louis. Retrieved 23 December 2026. Public domain, citation requested. The CSV files in Raw_Data retain the downloaded bytes. Seasonally adjusted stock and flow series. Data can be revised.

* a = [Inventories](https://fred.stlouisfed.org/series/BUSINV), USD million. [CSV](https://fred.stlouisfed.org/graph/fredgraph.csv?id=BUSINV)
* b = [Sales](https://fred.stlouisfed.org/series/TOTBUSSMSA), USD million. [CSV](https://fred.stlouisfed.org/graph/fredgraph.csv?id=TOTBUSSMSA)
* c = [Published ratio](https://fred.stlouisfed.org/series/ISRATIO), ratio. [CSV](https://fred.stlouisfed.org/graph/fredgraph.csv?id=ISRATIO)

One observation per period start and series. The series table defines units and labels. The performance table pivots observations by exact period. The indicator is a/b. Raw files are independent of the synthetic operating example.
