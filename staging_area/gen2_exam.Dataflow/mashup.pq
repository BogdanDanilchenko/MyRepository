[StagingDefinition = [Kind = "FastCopy"]]
section Section1;
shared salaries = let
  Source = Csv.Document(File.Contents("D:\Analytics_Framework\Sample_data\From AdvancedSQL\players\salaries.csv"), [Delimiter = ",", Columns = 24, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(Source, [PromoteAllScalars = true])
in
  #"Promoted headers";
shared school_details = let
  Source = Csv.Document(File.Contents("D:\Analytics_Framework\Sample_data\From AdvancedSQL\players\school_details.csv"), [Delimiter = ",", Columns = 24, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(Source, [PromoteAllScalars = true])
in
  #"Promoted headers";
shared schools = let
  Source = Csv.Document(File.Contents("D:\Analytics_Framework\Sample_data\From AdvancedSQL\players\schools.csv"), [Delimiter = ",", Columns = 24, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(Source, [PromoteAllScalars = true])
in
  #"Promoted headers";
shared #"players_main players" = let
  Source = Fabric.Warehouse([HierarchicalNavigation = null]),
  #"Navigation 1" = Source{[workspaceId = "e5366826-3850-4343-9e45-a8aed321fd10"]}[Data],
  #"Navigation 2" = #"Navigation 1"{[warehouseId = "3b266602-4e79-4179-ae9b-945a7e029ab3"]}[Data],
  #"Navigation 3" = #"Navigation 2"{[Schema = "players_main", Item = "players"]}[Data]
in
  #"Navigation 3";
