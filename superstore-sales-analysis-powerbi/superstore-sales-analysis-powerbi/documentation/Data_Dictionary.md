# Data dictionary

Orders: 7,000 rows, one per order line; OrderID repeats. Returns: one row per returned order. Both are fixed-seed synthetic data.

| Orders field | Type/unit | Meaning |
|---|---|---|
| OrderLineID | Text key | Unique line identifier |
| OrderID | Text key | Order key, repeats across lines |
| OrderDate, ShipDate | Date | ISO dates |
| ShipMode | Category | Shipping class |
| CustomerID, CustomerName | Text | Synthetic customer identity |
| Segment | Category | Consumer, Corporate, Home Office |
| State, Region | Category | Synthetic US geography |
| Channel | Category | Online, Retail, Phone |
| ProductID, ProductName | Text | Synthetic product identity |
| Category, SubCategory | Category | Product hierarchy |
| Quantity | Integer | Units on line |
| UnitPrice | USD | Pre-discount price |
| Discount | Decimal fraction | 0–0.30 |
| Sales | USD | UnitPrice × Quantity × (1−Discount) |
| Profit | USD | Simulated contribution after product cost |

Returns fields: ReturnID, OrderID, CustomerID, ReturnDate, ReturnReason. Prices, margins and returns are illustrative, not accounting-grade. No tax, inventory, currency conversion or return quantities modeled. Return rate = distinct returned orders / distinct orders.
