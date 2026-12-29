-- Headline figures
SELECT COUNT(*) AS people,
       SUM(hlt_medi = 'Yes') AS with_cover,
       ROUND(100.0 * SUM(CASE WHEN hlt_medi = 'Yes' THEN pweight ELSE 0 END)
             / SUM(pweight), 2) AS weighted_pct
FROM cover;

-- Cover by income
SELECT income_quintile, COUNT(*) AS people,
       SUM(hlt_medi = 'Yes') AS with_cover,
       ROUND(100.0 * AVG(hlt_medi = 'Yes'), 2) AS cover_pct
FROM cover
GROUP BY income_quintile
ORDER BY income_quintile;

-- Cover by employment
SELECT employ_Status2, COUNT(*) AS people,
       SUM(hlt_medi = 'Yes') AS with_cover,
       ROUND(100.0 * AVG(hlt_medi = 'Yes'), 2) AS cover_pct
FROM cover
GROUP BY employ_Status2;
