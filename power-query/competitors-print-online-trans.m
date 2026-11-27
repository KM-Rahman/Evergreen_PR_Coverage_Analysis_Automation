let
    Source = Excel.CurrentWorkbook(){[Name="Competitors_Print_Online"]}[Content],
    #"Changed Type" = Table.TransformColumnTypes(Source,{{"News Date", type date}, {"Media Name", type text}, {"Media Type", type text}, {"Media Tier", type text}, {"Region", type text}, {"Pub Place", type text}, {"Pub Freq", type text}, {"Pub Lang", type text}, {"Company/Org", type text}, {"News Title & Link", type text}, {"Title Translation", type text}, {"Tonality", type text}, {"Genre", type any}, {"Campaign", type text}, {"News Category", type text}, {"Sub Category", type text}, {"Page No", Int64.Type}, {"Col/Width", Int64.Type}, {"Inch/Height", Int64.Type}, {"Total Col*Inch/Pixel", Int64.Type}, {"Source", type text}, {"Ad Price(BDT)", type number}, {"PR Value(BDT)", type number}, {"News Reporter", type text}, {"Cir/Reach", Int64.Type}, {"Keyword", type any}}),
    #"Removed Columns" = Table.RemoveColumns(#"Changed Type",{"Media Name", "Media Type", "Media Tier", "Region", "Pub Place", "Pub Freq", "Pub Lang", "News Title & Link", "Title Translation", "Tonality", "Genre", "Campaign", "News Category", "Sub Category", "Page No", "Col/Width", "Inch/Height", "Total Col*Inch/Pixel", "Source", "Ad Price(BDT)", "PR Value(BDT)", "News Reporter", "Cir/Reach", "Keyword"}),
    #"Added Custom" = Table.AddColumn(#"Removed Columns", "Custom Company", each let name = [#"Company/Org"] in
if Text.StartsWith(name, "Evergreen") then "Evergreen" 
else if Text.StartsWith(name, "Bluewave") then "Bluewave"
else if Text.StartsWith(name, "Bluewave") then "Bluewave"
else if Text.StartsWith(name, "Nestlé") then "Mintlé"
else if Text.StartsWith(name, "Harvest") then "Harvest"
else if Text.StartsWith(name, "Kohinoor Chemical") then "Rubinoor"
else if Text.StartsWith(name, "Keya") then "Shreya"
else if Text.StartsWith(name, "Ispahani") then "Istambuli"
else if Text.StartsWith(name, "Delta") then "Delta"
else if Text.StartsWith(name, "Haven") then "Haven"
else if Text.StartsWith(name, "Eastwave") then "Eastwave"
else if Text.StartsWith(name, "Remark") then "Xemark"
else if Text.StartsWith(name, "Nexa") then "Nexa"
else name)
in
    #"Added Custom"