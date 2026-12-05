# Star schema guidance

Use single-direction one-to-many dimension-to-fact relationships. Never directly join FactOrders and FactReturns.
- FactOrders: orders.csv, order-line grain.
- FactReturns: returns.csv, returned-order grain.
- DimDate: continuous 2022-01-01 through 2025-12-31; mark as date table and actively relate OrderDate. Use inactive ShipDate or role-playing date as needed.
- DimProduct: distinct ProductID, ProductName, Category, SubCategory.
- DimCustomer: distinct CustomerID, CustomerName, Segment; connect to both facts.
- DimGeography: distinct State, Region; connect to FactOrders.

Date table DAX: `DimDate = ADDCOLUMNS(CALENDAR(DATE(2022,1,1),DATE(2025,12,31)), "Year",YEAR([Date]), "Month Number",MONTH([Date]), "Month",FORMAT([Date],"MMM"))`. Sort Month by Month Number. Use dimensions on axes/slicers. Return measures count distinct OrderID; TREATAS maps returns to order sales.
