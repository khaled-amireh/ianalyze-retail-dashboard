let
    Source = Csv.Document(File.Contents(DataFilePath), [Delimiter=",", Columns=20, Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Headers = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Types = Table.TransformColumnTypes(Headers, {{"Line ID", type text}, {"Order ID", type text}, {"Order Date", type date}, {"Customer ID", type text}, {"Customer Segment", type text}, {"Location", type text}, {"Country", type text}, {"City", type text}, {"Region", type text}, {"Category", type text}, {"Sub-Category", type text}, {"Product ID", type text}, {"Product Name", type text}, {"Quantity", Int64.Type}, {"Unit Price", Currency.Type}, {"Discount", type number}, {"Sales", Currency.Type}, {"Cost", Currency.Type}, {"Profit", Currency.Type}, {"Ship Mode", type text}}, "en-US"),
    Year = Table.AddColumn(Types, "Year", each Date.Year([Order Date]), Int64.Type),
    Month = Table.AddColumn(Year, "Year Month", each Date.ToText([Order Date], "yyyy-MM", "en-US"), type text),
    Quarter = Table.AddColumn(Month, "Quarter", each Text.From([Year]) & "-Q" & Text.From(Date.QuarterOfYear([Order Date])), type text),
    Status = Table.AddColumn(Quarter, "Profit Status", each if [Profit] < 0 then "Loss" else if [Profit] = 0 then "Break-even" else "Profit", type text)
in
    Status
