let
    Source = Excel.CurrentWorkbook(){[Name="Competitors_TV"]}[Content],
    #"Changed Type" = Table.TransformColumnTypes(Source,{{"News Date", type date}, {"Media Name", type text}, {"Company/Org", type text}, {"News Title", type text}, {"Title Translation", type text}, {"News Link", type text}, {"Peak/off-peak", type text}, {"Telecast Time", type time}, {"End Time", type time}, {"Duration(sec)", Int64.Type}, {"Tonality", type text}, {"News Category", type text}, {"Sub Category", type text}, {"Campaign", type text}, {"Mode", type text}, {"Ad Price(BDT)", type number}, {"PR Value(BDT)", type number}, {"Reporter", type text}}),
    #"Removed Columns" = Table.RemoveColumns(#"Changed Type",{"Media Name", "News Title", "Title Translation", "News Link", "Peak/off-peak", "Telecast Time", "End Time", "Duration(sec)", "Tonality", "News Category", "Sub Category", "Campaign", "Mode", "Ad Price(BDT)", "PR Value(BDT)", "Reporter"}),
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