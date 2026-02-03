--Q.NO-1: Determine the total number of leads available in the dataset.
SELECT COUNT(*) Total_leads FROM leads;

----------------------------------------------------------------------------------------

--Q.NO-2: Calculate the number of converted leads and the number of non-converted leads in the dataset.
SELECT
  COUNT(CASE WHEN "Converted" = '1' THEN 1 END) AS converted_leads,
  COUNT(CASE WHEN "Converted" = '0' THEN 1 END) AS non_converted_leads
FROM leads;

----------------------------------------------------------------------------------------

--Q.NO-3: What is the overall lead conversion rate (%) for the business?
SELECT
  COUNT(CASE WHEN "Converted" = '1' THEN 1 END) * 100.0 / COUNT(*) 
  AS conversion_rate_percentage
FROM leads;

----------------------------------------------------------------------------------------

--Q.NO-4: Which lead sources are generating the highest number of leads?
SELECT  "Lead Source", COUNT("Lead Source") FROM leads
GROUP BY "Lead Source"
ORDER BY COUNT("Lead Source") DESC

----------------------------------------------------------------------------------------

--Q.NO-5: Which lead sources have the highest lead conversion rate?
SELECT
  "Lead Source",
  COUNT(CASE WHEN "Converted" = '1' THEN 1 END) * 100.0 / COUNT(*) 
    AS conversion_rate_percentage
FROM leads
GROUP BY "Lead Source"
ORDER BY conversion_rate_percentage DESC;

----------------------------------------------------------------------------------------

--Q.NO-6: Which lead source generates high traffic but low conversion (poor lead quality)?
SELECT
  "Lead Source",
  AVG("TotalVisits"::INT) AS avg_visits,
  COUNT(CASE WHEN "Converted" = '1' THEN 1 END) * 100.0 / COUNT(*) 
    AS conversion_rate_percentage
FROM leads
GROUP BY "Lead Source"
ORDER BY avg_visits DESC, conversion_rate_percentage ASC;
--Sources with high traffic but low conversion indicate poor lead quality and need marketing optimization.”

----------------------------------------------------------------------------------------

--Q.NO-7: Do converted leads spend more time on the website than non-converted leads?
SELECT
  "Converted",
  AVG("Total Time Spent on Website"::INT) AS avg_time_spent
FROM leads
GROUP BY "Converted";
--Converted leads generally spend more time engaging with the website.

----------------------------------------------------------------------------------------

--Q.NO-8: Do converted leads visit the website more frequently?
SELECT
  "Converted",
  AVG("TotalVisits"::INT) AS avg_visits
FROM leads
GROUP BY "Converted";
--Higher visit frequency often indicates stronger interest and higher conversion probability.

----------------------------------------------------------------------------------------

--Q.NO-8: Do converted leads view more pages per visit?
SELECT
  "Converted",
  AVG("Page Views Per Visit"::FLOAT) AS avg_page_views
FROM leads
GROUP BY "Converted";
--Leads with higher engagement metrics are more likely to convert, helping counselors prioritize follow-ups.

----------------------------------------------------------------------------------------

--Q.NO-9: Which lead sources contribute the highest number of conversions?
SELECT
  "Lead Source",
  COUNT(*) AS converted_leads
FROM leads
WHERE "Converted" = '1'
GROUP BY "Lead Source"
ORDER BY converted_leads DESC;
--Helps identify which marketing channels bring quality leads.

----------------------------------------------------------------------------------------

--Q.NO-10: What percentage of leads are lost (not converted)?
SELECT
  COUNT(CASE WHEN "Converted" = '0' THEN 1 END) * 100.0 / COUNT(*) 
    AS lost_lead_percentage
FROM leads;
--Shows overall lead leakage and improvement scope.

----------------------------------------------------------------------------------------

--Q.NO-11: Which lead origin performs better in terms of conversion rate?
SELECT
  "Lead Origin",
  COUNT(CASE WHEN "Converted" = '1' THEN 1 END) * 100.0 / COUNT(*) 
    AS conversion_rate_percentage
FROM leads
GROUP BY "Lead Origin"
ORDER BY conversion_rate_percentage DESC;
--Identifies whether inbound, outbound, or referral leads convert better.

----------------------------------------------------------------------------------------

--Q.NO-12: Which lead sources need improvement due to low conversion rate?
SELECT
  "Lead Source",
  COUNT(CASE WHEN "Converted" = '1' THEN 1 END) * 100.0 / COUNT(*) 
    AS conversion_rate_percentage
FROM leads
GROUP BY "Lead Source"
ORDER BY conversion_rate_percentage ASC;
--Helps business decide where to optimize campaigns or reduce spending.

----------------------------------------------------------------------------------------




