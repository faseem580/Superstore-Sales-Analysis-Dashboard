// Change path; load returns.csv separately and type ReturnDate as date.
let
 Source=Csv.Document(File.Contents("C:\YOUR\PATH\data\orders.csv"),[Delimiter=",",Encoding=65001,QuoteStyle=QuoteStyle.Csv]),
 Headers=Table.PromoteHeaders(Source,[PromoteAllScalars=true]),
 Types=Table.TransformColumnTypes(Headers,{{"OrderLineID",type text},{"OrderID",type text},{"OrderDate",type date},{"ShipDate",type date},{"CustomerID",type text},{"ProductID",type text},{"Quantity",Int64.Type},{"UnitPrice",Currency.Type},{"Discount",Percentage.Type},{"Sales",Currency.Type},{"Profit",Currency.Type}},"en-US"),
 Clean=Table.TransformColumns(Types,{{"CustomerName",each Text.Trim(Text.Clean(_)),type text},{"ProductName",each Text.Trim(Text.Clean(_)),type text},{"State",each Text.Trim(Text.Clean(_)),type text}}),
 Valid=Table.SelectRows(Clean,each [OrderID]<>null and [OrderDate]<>null and [Sales]<>null)
in Valid
// Keep returns as separate fact; merging duplicates additive values.
