let
    Source = Table.Combine({Print_Online_Transformed, TV_Transformed}),
    #"Replaced Value" = Table.ReplaceValue(Source,null,"TV",Replacer.ReplaceValue,{"Media Type"}),
    #"Removed Columns" = Table.RemoveColumns(#"Replaced Value",{"Pub Freq", "Pub Lang", "News Category", "Sub Category", "Page No", "Col/Width", "Inch/Height", "Source", "News Reporter", "Keyword", "News Link", "Peak/off-peak", "Telecast Time", "End Time", "Mode", "Reporter", "PR Topic", "Ad Price(BDT)", "Cir/Reach"}),
    #"Trimmed Text" = Table.TransformColumns(#"Removed Columns",{{"Pub Place", Text.Trim, type text}}),
    #"Added Custom (PR Value M)" = Table.AddColumn(#"Trimmed Text", "PR Value (BDT in Million)", each [#"PR Value(BDT)"]/1000000),
    #"Changed Type" = Table.TransformColumnTypes(#"Added Custom (PR Value M)",{{"PR Value (BDT in Million)", type number}}),
    #"Added Custom (Updated Media Type)" = Table.AddColumn(#"Changed Type", "Updated Media Type", each if [#"PR Value(BDT)"] = 0 then
"Digital" else
[Media Type]),
    #"Removed Columns (Media Type)" = Table.RemoveColumns(#"Added Custom (Updated Media Type)",{"Media Type"}),
    #"Renamed Columns" = Table.RenameColumns(#"Removed Columns (Media Type)",{{"Updated Media Type", "Media Type"}}),
    #"Reordered Columns" = Table.ReorderColumns(#"Renamed Columns",{"News Date", "Media Name", "Media Type", "Media Tier", "Company/Org", "Tonality", "Genre/PR Type", "Campaign", "Total Col*Inch/Pixel/Dur(sec)", "PR Value(BDT)", "News Type", "Core Pillars", "Sub-Core Pillars", "PR Agency/Evergreen", "PR Value (BDT in Million)"}),
    #"Added Custom (Genre/PR Type 2)" = Table.AddColumn(#"Reordered Columns", "Genre/PR Type 2", each if [#"Genre/PR Type"] <> "Brand PR" then "Corporate PR" else "Brand PR"),
    #"Removed Columns2" = Table.RemoveColumns(#"Added Custom (Genre/PR Type 2)",{"Genre/PR Type"}),
    #"Renamed Columns1" = Table.RenameColumns(#"Removed Columns2",{{"Genre/PR Type 2", "Genre/PR Type"}}),
    #"Added Custom (Division)" = Table.AddColumn(#"Renamed Columns1", "Division", each let
        region = [Region],
        pubPlace = [Pub Place],
        isGlobal =  List.Contains({"Global", "International"}, region)
    in
        if  List.Contains({"Dhaka", "Faridpur", "Gazipur", "Gopalganj", "Kishoreganj", "Madaripur", "Manikganj", "Munshiganj", "Narayanganj", "Narsingdi", "Rajbari", "Shariatpur", "Tangail"}, pubPlace) then
            "Dhaka"
        else if List.Contains({"Bandarban", "Brahmanbaria", "Chandpur", "Chittagong", "Chattogram", "Comilla", "Cox's Bazar", "Feni", "Khagrachhari", "Lakshmipur", "Noakhali", "Rangamati"}, pubPlace) then
            "Chattogram"
        else if List.Contains({"Bogura", "Bogra", "Jaipurhat", "Naogaon", "Natore", "Chapai Nawabganj", "Pabna", "Rajshahi", "Sirajganj"}, pubPlace) then
            "Rajshahi"
        else if List.Contains({"Bagerhat", "Chuadanga", "Jashore", "Jhenaidah", "Khulna", "Kushtia", "Magura", "Meherpur", "Narail", "Satkhira"}, pubPlace) then
            "Khulna"
        else if List.Contains({"Barishal", "Barisal", "Barguna", "Bhola", "Jhalokati", "Jhalakathi", "Patuakhali", "Pirojpur"}, pubPlace) then
            "Barishal"
        else if List.Contains({"Habiganj", "Moulvibazar", "Sunamganj", "Sylhet"}, pubPlace) then
            "Sylhet"
        else if List.Contains({"Dinajpur", "Gaibandha", "Kurigram", "Lalmonirhat", "Nilphamari", "Panchagarh", "Rangpur", "Thakurgaon"}, pubPlace) then
            "Rangpur"
        else if List.Contains({"Jamalpur", "Mymensingh", "Netrokona", "Sherpur"}, pubPlace) then
            "Mymensingh"
        else if isGlobal then
            null
        else
            null),
    #"Reordered Columns1" = Table.ReorderColumns(#"Added Custom (Division)",{"News Date", "Media Name", "Media Type", "Media Tier", "Company/Org", "Tonality", "Genre/PR Type", "Campaign", "Total Col*Inch/Pixel/Dur(sec)", "PR Value(BDT)", "News Type", "Core Pillars", "Sub-Core Pillars", "PR Agency/Evergreen", "PR Value (BDT in Million)"}),
    #"Added Custom (Exclusiveness)" = Table.AddColumn(
    #"Reordered Columns1", 
    "Exclusiveness", 
    each if Text.Upper(Text.Trim([#"Genre/PR Type"])) = "CORPORATE PR" 
         and Text.Upper(Text.Trim([News Type])) <> "PRESS RELEASE" 
        then "Exclusive" 
        else "Non-exclusive",
    type text
),
    #"Replaced Value1" = Table.ReplaceValue(#"Added Custom (Exclusiveness)","Negative","Neutral",Replacer.ReplaceText,{"Tonality"}),
    #"Removed Columns3" = Table.RemoveColumns(#"Replaced Value1",{"Region"}),
    #"Renamed Columns2" = Table.RenameColumns(#"Removed Columns3",{{"Pub Place", "District"}}),
    #"Reordered Columns2" = Table.ReorderColumns(#"Renamed Columns2",{"News Date", "Media Name", "Media Type", "Division", "District", "Media Tier", "News Title & Link", "Title Translation", "Company/Org", "Tonality", "Total Col*Inch/Pixel/Dur(sec)", "PR Value(BDT)", "Genre/PR Type", "Campaign", "News Type", "Core Pillars", "Sub-Core Pillars", "PR Agency/Evergreen", "Exclusiveness", "PR Value (BDT in Million)"}),
    #"Added Custom (Is_Special)" = Table.AddColumn(#"Reordered Columns2", "Is_Special", each if
[News Type] <> "Press Release" and [News Type] <> null then
"Special"
else if [News Type] = "Press Release" then
"Press Release" else
null),
    #"Added Custom (Coverage Type)" = Table.AddColumn(#"Added Custom (Is_Special)", "Coverage Type", each if [#"Genre/PR Type"] = "Corporate PR" and ([#"PR Agency/Evergreen"] = "Evergreen" or [#"PR Agency/Evergreen"] = "Agency") then
    "Push"
else if [#"Genre/PR Type"] = "Brand PR" then
    [#"Genre/PR Type"]
else
    "Industry")
in
    #"Added Custom (Coverage Type)"