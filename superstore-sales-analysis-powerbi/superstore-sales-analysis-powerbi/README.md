# Superstore Sales Analysis | Power BI

Advanced portfolio project analyzing sales, profit, products, customers, geography, returns and trends. All records are **synthetic** and for demonstration only.

![Dashboard mockup](Screenshots/executive-overview.svg)

## Highlights
- 7,000 order lines (2022–2025), 220 synthetic customers and separate returns data.
- Star schema guidance, Power Query M examples, advanced DAX, five-page design and QA guide.
- **No `.pbix` is included.** Build and save the actual report in Power BI Desktop using the supplied CSVs and instructions.

## Setup
1. Install Microsoft Power BI Desktop for Windows.
2. Import `data/orders.csv` and `data/returns.csv` via Get Data → Text/CSV; apply types from `powerbi/Power_Query_M_Examples.pq`.
3. Create relationships and a marked date table per `documentation/Data_Model.md`.
4. Add `powerbi/DAX_Measures.dax`, build pages per `documentation/Report_Specification.md`, and save as `Superstore_Sales_Analysis.pbix`.

## Contents
`data/` CSVs · `powerbi/` DAX and M · `documentation/` dictionary/model/report/QA · `Screenshots/` SVG mockups · `LINKEDIN_POST.md` draft.

Requirement: Power BI Desktop for Windows. No Python dependencies needed to use included assets. SVGs are design mockups, not report captures; replace with genuine screenshots after building the PBIX.
