 
/*/* COUNT(*) AS number_of_observations,
MIN(time_period) AS time_period,
MAX(time_period) AS time_period,
COUNT(Distinct country_name) AS number_of_countries,
AVG(Pct_managed_drinking_water_services) AS AVG_Pct_managed_drinking_water_services
FROM access_to_basic_services;?
SELECT 
Country_name, 
Time_period,
ROUND(Est_gdp_in_billions) AS Round_Est_gdp_in_billions,
LOG(Est_gdp_in_billions) AS Log_Est_gdp_in_billions,
SQRT(Est_gdp_in_billions) AS SQRT_Est_gdp_in_billions
FROM access_to_basic_services;?
SELECT 
Region,
Sub_region,
MIN(Pct_managed_drinking_water_services) AS Min_Pct_managed_drinking_water_services,
MAX(Pct_managed_drinking_water_services) AS Max_Pct_managed_drinking_water_services,
AVG(Pct_managed_drinking_water_services) AS Avg_Pct_managed_drinking_water_services,
COUNT(DISTINCT Country_name) AS Number_of_countries,
SUM(Est_gdp_in_billions) AS Sum_Est_gdp_in_billions
FROM access_to_basic_services
WHERE time_period =2020
AND Pct_managed_drinking_water_services <60
GROUP BY
Region,Sub_region
HAVING  Number_of_countries <4
ORDER BY
Sum_Est_gdp_in_billions ASC
SELECT
Sub_region,
Country_name,
Land_area,
 ROUND(Land_area/SUM(Land_area) OVER 
(PARTITION BY Sub_region)*100) AS Pct_sub_region_land_area
FROM access_to_basic_services
WHERE 
time_period =2020
AND land_area is not NULL
SELECT
Sub_region,
Country_name,
Time_period,
Est_population_in_millions,
ROUND(AVG(Est_population_in_millions) OVER (PARTITION BY Sub_region
ORDER BY Time_period),4) AS Running_avg_population
FROM access_to_basic_services
WHERE 
Est_population_in_millions is not NULL;
SELECT 
Country_name,
Time_period,
Pct_managed_drinking_water_services,
RANK() OVER (PARTITION BY Time_period
 ORDER BY Pct_managed_drinking_water_services ASC) AS Rank_of_water_services
FROM access_to_basic_services;
SELECT 
Country_name,
Time_period,
Pct_managed_drinking_water_services,
LAG(Pct_managed_drinking_water_services) OVER (PARTITION BY country_name
 ORDER BY Time_period ASC) AS Prev_year_Pct_managed_drinking_water_services,
Pct_managed_drinking_water_services- LAG(Pct_managed_drinking_water_services) OVER (PARTITION BY country_name
 ORDER BY Time_period ASC) AS Arc_year_Pct_managed_drinking_water_services
FROM access_to_basic_services;
SELECT 
Country_name,
Time_period,
CAST(Pct_managed_drinking_water_services AS DECIMAL(6,2))  AS Pct_managed_drinking_water_services_2DP
FROM access_to_basic_services;
SELECT 
distinct country_name,
 LENGTH (Country_name) AS String_length,
 POSITION('(' IN Country_name) As Pos_opening_bracket,
 RTRIM (LEFT (Country_name, POSITION('(' IN Country_name)-1)) As New_country_name,
 LENGTH(RTRIM(LEFT (Country_name, POSITION('(' IN Country_name)-1))) As New_country_name_length
FROM united_nations.access_to_basic_services
WHERE Country_name LIKE '%(%)%';/*/
/*/SELECT
DISTINCT Country_name,
Time_period, 
Est_population_in_millions,
CONCAT(
SUBSTRING(IFNULL(UPPER(Country_name),'UNKNOWN'),1,4),
SUBSTRING(IFNULL(Time_period, 'UNKNOWN'),1,4),
SUBSTRING(IFNULL(Est_population_in_millions,'UNKNOWN'),-7)
)AS Country_ID
FROM access_to_basic_services;/*/
SELECT Region
FROM access_to_basic_services;