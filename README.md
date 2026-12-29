# Medical aid cover among young adults in the Western Cape

Which young adults have medical aid, and how does cover differ by income, education and employment?

![Report overview](Overview.png)

## Data
- Source: Statistics South Africa, General Household Survey, via DataFirst ([2021](https://www.datafirst.uct.ac.za/dataportal/index.php/catalog/905), [2022](https://www.datafirst.uct.ac.za/dataportal/index.php/catalog/945))
- Starting point: a pre-cleaned sample of 250 Western Cape records, ages 18–35
- The data is not included in this repository

## Tools
Power BI (Power Query, DAX) and SQL (SQLite)

## What I did
1. Reduced 330 columns to the few needed, leaving out household and person ID numbers.
2. Rebuilt the age bands and labelled missing categories as "Unknown".
3. Created DAX measures, including a survey-weighted cover rate.
4. Checked the headline, income and employment figures in SQL. They matched the report.

## Findings
| Measure | Result |
|---|---|
| Medical aid cover, weighted | 17.0% |
| Medical aid cover, unweighted | 15.6% (39 of 250) |
| Highest income quintile (Q5) | 42.9% (21 of 49) |
| Post-secondary education | 58.6% (17 of 29) |
| Unemployed | 0% (0 of 34) |

**So what:** in this sample, cover is concentrated in the top income quintile and among people with post-secondary education. A health business could investigate whether lower-cost products would suit employed young adults without cover.

## Limitations
- The sample is small, so group results are indicative only.
- Weighted figures for this sample are not official provincial estimates.
- Group charts are unweighted.
- Cover does not rise steadily with income (Q2 and Q4 are lower than the quintiles before them).
- The income chart leaves out 3 people with unknown income. The education chart leaves out 2 (1 unknown, 1 with no schooling).
- 15 rows repeat a household number, person number and year. I have not yet resolved why.
- These are associations, not proof of cause.

## Files
- `powerquery.m`: data preparation
- `measures.dax`: DAX measures
- `checks.sql`: SQL checks (they query a table named `cover`, loaded from the data)
