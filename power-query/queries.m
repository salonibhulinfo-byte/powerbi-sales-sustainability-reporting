// Power Query (M) - example cleaning steps
let
    Source = Csv.Document(File.Contents("data/sample_data.csv"),[Delimiter=",",Encoding=65001]),
    Promoted = Table.PromoteHeaders(Source,[PromoteAllScalars=true]),
    Typed = Table.TransformColumnTypes(Promoted,{{"date",type date}}),
    Trimmed = Table.TransformColumns(Typed,{},Text.Trim),
    NoBlanks = Table.SelectRows(Trimmed, each [date] <> null),
    Deduped = Table.Distinct(NoBlanks)
in
    Deduped
