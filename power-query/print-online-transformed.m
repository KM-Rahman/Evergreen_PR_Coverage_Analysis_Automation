let
    Source = Excel.CurrentWorkbook(){[Name="Print_Online_Raw"]}[Content],
    #"Changed Type" = Table.TransformColumnTypes(Source,{{"News Date", type datetime}, {"Media Name", type text}, {"Media Type", type text}, {"Media Tier", type text}, {"Region", type text}, {"Pub Place", type text}, {"Pub Freq", type text}, {"Pub Lang", type text}, {"Company/Org", type text}, {"News Title & Link", type text}, {"Title Translation", type text}, {"Tonality", type text}, {"Genre/PR Type", type text}, {"Campaign", type text}, {"News Category", type text}, {"Sub Category", type any}, {"Page No", Int64.Type}, {"Col/Width", Int64.Type}, {"Inch/Height", Int64.Type}, {"Total Col*Inch/Pixel/Dur(sec)", Int64.Type}, {"Source", type text}, {"Ad Price(BDT)", type number}, {"PR Value(BDT)", type number}, {"News Reporter", type text}, {"Cir/Reach", Int64.Type}, {"Keyword", type any}, {"PR Topic", type text}, {"News Type", type text}, {"Core Pillars", type text}, {"Sub-Core Pillars", type text}, {"PR Agency/Evergreen", type text}}),
    #"Extracted Date" = Table.TransformColumns(#"Changed Type",{{"News Date", DateTime.Date, type date}}),
    #"Replaced Value" = Table.ReplaceValue(#"Extracted Date","National","Print",Replacer.ReplaceText,{"Media Type"}),
    #"Replaced Value1" = Table.ReplaceValue(#"Replaced Value","Local","Print",Replacer.ReplaceText,{"Media Type"})
in
    #"Replaced Value1"