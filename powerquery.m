let
    Source = Excel.Workbook(File.Contents("C:\YourFolder\ghs_cleaned_sample_250.xlsx"), null, true),
    Sheet = Source{[Item="Sheet1", Kind="Sheet"]}[Data],
    Headers = Table.PromoteHeaders(Sheet, [PromoteAllScalars=true]),
    Keep = Table.SelectColumns(Headers, {"year","sex","race","age","geotype","metro",
        "educ_group","nsc_pass","par_educ","employ_Status2","hlt_medi",
        "totmhinc","hhincome_q","hholdsz","pweight"}),
    Types = Table.TransformColumnTypes(Keep, {{"year", Int64.Type}, {"age", Int64.Type},
        {"totmhinc", type number}, {"hhincome_q", Int64.Type},
        {"hholdsz", Int64.Type}, {"pweight", type number}}),
    Unknowns = Table.ReplaceValue(Types, null, "Unknown", Replacer.ReplaceValue,
        {"educ_group","nsc_pass","par_educ"}),
    AgeBand = Table.AddColumn(Unknowns, "age_band", each
        if [age] <= 19 then "18-19" else if [age] <= 24 then "20-24"
        else if [age] <= 29 then "25-29" else "30-35", type text),
    Quintile = Table.AddColumn(AgeBand, "income_quintile", each
        if [hhincome_q] = null then "Unknown" else "Q" & Text.From([hhincome_q]), type text),
    Key = Table.AddIndexColumn(Quintile, "person_key", 1, 1, Int64.Type)
in
    Key
