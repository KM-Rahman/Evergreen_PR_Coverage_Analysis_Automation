let
    Source = Excel.CurrentWorkbook(){[Name="TV_Raw"]}[Content],
    #"Changed Type" = Table.TransformColumnTypes(Source,{{"News Date", type datetime}, {"Media Name", type text}, {"Company/Org", type text}, {"News Title", type text}, {"Title Translation", type text}, {"News Link", type text}, {"Peak/off-peak", type text}, {"Telecast Time", type time}, {"End Time", type time}, {"Total Col*Inch/Pixel/Dur(sec)", Int64.Type}, {"Tonality", type text}, {"News Category", type text}, {"Sub Category", type any}, {"Genre/PR Type", type text}, {"Campaign", type text}, {"Mode", type text}, {"Ad Price(BDT)", type number}, {"PR Value(BDT)", type number}, {"Reporter", type text}, {"PR Topic", type text}, {"News Type", type text}, {"Core Pillars", type text}, {"Sub-Core Pillars", type text}, {"PR Agency/Evergreen", type text}}),
    #"Extracted Date" = Table.TransformColumns(#"Changed Type",{{"News Date", DateTime.Date, type date}}),
    #"Renamed Columns" = Table.RenameColumns(#"Extracted Date",{{"News Title", "News Title & Link"}})
in
    #"Renamed Columns"