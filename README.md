# Warehouse replenishment

## 2025 operating review

[Interactive Excel dashboard](Executive.xlsx) · [Power BI source and DAX tests](Management_PBIP.zip) · [Validation](Dashboard_QA.md) · [Results](Reconciled.csv) · [Defect register](Dashboard_Defects.csv)

Choose a scope in B2 to compare 2025 with 2024. Breakdown compares all groups. The operating data are synthetic. External US benchmarks appear separately in Review.xlsx and on the benchmark report page.

![Executive workbook rendered with LibreOffice](Executive.png)

The revised Power BI source compares Received vs Shipped by month and shows Short units by hub. Extract the full archive and open Management/Sales.pbip. The existing PowerBI folder preserves the earlier version. Native desktop testing and PBIX export are pending.


In 2026-10, months of sales reached 1.33, compared with 1.43 a year earlier. This US benchmark is separate from the synthetic operating case in packs.

![Excel dashboard](Excel.png)

## Management question

Divide end-of-month total business inventories by monthly sales. Compare the result to the published ratio. Never add inventory across months. Compare days of cover with replenishment lead time at SKU level before expanding purchase orders.

## Operating case

Delhi in 2024-03 recorded the largest shortage (packs) at 428.00. Ties show the first occurrence. A hub places an order below 105 packs to restore 230. Receipts occur the next month. Lead days apply only on receipt. Shortage counts unmet demand. Compare closing balances at month end only.

[Operating dashboard](Operations.xlsx) · [Benchmark workbook](Review.xlsx) · [Management report](Management.pdf) · [Operating PDF](Business_Analysis/Operations.pdf)

![Simulated operating dashboard](Operations.png)

## Explore the files

| Work area | Direct links |
|---|---|
| Public benchmark | [Original data](Raw_Data) · [Cleaned tables](Cleaned_Data) · [Sources and licensing](Documentation/Sources.md) |
| Simulated operations | [Events](Synthetic/Events.csv) · [Monthly summary](Synthetic/Monthly.csv) · [Power Query](Synthetic/Import.pq) |
| PostgreSQL | [Schema and imports](Database) · [Analysis and checks](SQL_Queries) · [Executed results](Query_Results) |
| Evidence | [Quality checks](Data_Quality_Report/Checks.md) · [Management findings](Business_Analysis/Review.md) · [Architecture, KPIs, dictionary and reproduction](Documentation/Guide.md) |
| Power BI | [Source project](PowerBI) · [Measures](PowerBI/Measures.md) · [Model](PowerBI/Sales.SemanticModel/model.bim) |

Select the reporting group in B3 and year in D3 of Operations. The US data and simulated Indian operations use separate calculations. The screenshots show Excel. Power BI Desktop testing, DAX execution and PBIX export remain outstanding.

Use Code → Download ZIP to obtain the current repository, including the complete PBIP folder. The [original backup](Inventory_MIS.zip) and [archive hashes](SHA256SUMS.txt) preserve the previous snapshot. [Current checksums](Current_SHA256.txt) cover the live deliverables excluding the checksum file and publication automation.
