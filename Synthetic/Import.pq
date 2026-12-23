(EventsPath as text) as table =>
let
    Source = Csv.Document(File.Contents(EventsPath), [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Promoted = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Names = Table.ColumnNames(Promoted),
    Trimmed = Table.TransformColumns(Promoted,List.Transform(Names, each {_, Text.Trim, type text})),
    Required = if List.AnyTrue(List.Transform(Table.ToRows(Trimmed), each List.ContainsAny(_, {null, ""}))) then error "Missing field" else Trimmed,
    Typed = Table.TransformColumnTypes(Required, {{"month", type text}, {"warehouse", type text}, {"sku", Int64.Type}, {"supplier", Int64.Type}, {"opening", Int64.Type}, {"received", Int64.Type}, {"demand", Int64.Type}, {"shipped", Int64.Type}, {"closing", Int64.Type}, {"ordered", Int64.Type}, {"lead_days", Int64.Type}, {"shortage", Int64.Type}}, "en-US"),
    Checked = if Table.RowCount(Table.Distinct(Typed,{"month", "warehouse", "sku"})) <> Table.RowCount(Typed) then error "Duplicate event key" else Typed
in
    Checked
