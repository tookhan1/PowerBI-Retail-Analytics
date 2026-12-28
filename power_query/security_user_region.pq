// security_user_region.pq
// Paste into Power BI Desktop > Power Query Editor > New Blank Query > Advanced Editor.
// Prerequisite: a Text Parameter named `RawDataFolder`: a web address (default: this repo's raw_data on GitHub)
// or a local folder (e.g., C:\projects\pbi-retail\raw_data).

let
    // Read from GitHub when RawDataFolder is a web address, else from a local folder (trailing slash optional)
    IsWeb = Text.StartsWith(RawDataFolder, "http"),
    FileBytes = if IsWeb
        then Web.Contents(Text.TrimEnd(RawDataFolder, "/") & "/security_user_region.csv")
        else File.Contents(Text.TrimEnd(RawDataFolder, "\") & "\security_user_region.csv"),
    Source = Csv.Document(
        FileBytes,
        [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]
    ),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),

    TypedColumns = Table.TransformColumnTypes(
        PromotedHeaders,
        {
            {"UserEmail", type text},
            {"Region", type text}
        },
        "en-US"
    ),

    CleanedText = Table.TransformColumns(
        TypedColumns,
        {
            {"UserEmail", each Text.Lower(Text.Trim(_)), type text},
            {"Region", each Text.Trim(_), type text}
        }
    ),

    DistinctRows = Table.Distinct(CleanedText)
in
    DistinctRows
