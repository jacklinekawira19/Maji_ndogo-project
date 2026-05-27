/*/CREATE TABLE Geographic_location(
Country_name varchar(37) PRIMARY KEY,
Sub_region varchar(25) ,
Region varchar(32) ,
Land_area decimal(10,2));/*/
/*/INSERT INTO geographic_location (Country_name,Sub_region,Region ,Land_area)
SELECT Country_name,
Sub_region,
Region ,
AVG (Land_area) AS country_area
FROM access_to_basic_services
GROUP BY Country_name,
Sub_region,
Region;/*/
/*/CREATE TABLE Basic_services(
Country_name varchar(37),
Time_period int ,
Pct_managed_drinking_water_services decimal(5,2) ,
Pct_managed_sanitation_services decimal(5,2),
PRIMARY KEY (Country_name,Time_period ),
FOREIGN KEY (country_name) REFERENCES geographic_location(country_name));/*/
/*/INSERT INTO basic_services(Country_name,Time_period,Pct_managed_drinking_water_services,Pct_managed_sanitation_services)
SELECT Country_name,
Time_period,
Pct_managed_drinking_water_services,
Pct_managed_sanitation_services
FROM access_to_basic_services;/*/

/*/CREATE TABLE Economic_indicators(
Country_name varchar(37),
Time_period int ,
Est_population_in_millions decimal(11,6) ,
Est_gdp_in_billions decimal(8,2) ,
Pct_unemployment decimal(5,2), 
PRIMARY KEY (Country_name,Time_period ),
FOREIGN KEY (country_name) REFERENCES geographic_location(country_name));/*/
/*/INSERT INTO economic_indicators (Country_name,Time_period,Est_population_in_millions,Est_gdp_in_billions,Pct_unemployment)
SELECT Country_name,
Time_period,
Est_population_in_millions,
Est_gdp_in_billions,
Pct_unemployment
FROM access_to_basic_services;/*/
/*/DROP TABLE country_list;/*/
/*/SELECT *
FROM geographic_location AS geo
LEFT JOIN economic_indicators AS econ
ON geo.country_name = econ.country_name
LEFT JOIN basic_services AS svc
ON geo.country_name = svc.country_name
AND econ.time_period = svc.time_period;/*/
/*/SELECT loc.country_name,
eco.time_period,
IFNULL(eco.pct_unemployment, 19.59) AS Pct_unemployment_imputed
FROM geographic_location AS loc
LEFT JOIN economic_indicators AS eco
ON eco.country_name = loc.country_name
WHERE Region LIKE '%Central and Southern Asia%';/*/
/*/select Country_name,
ROUND (Land_area/(3888270.00)*100) AS pct_regional_land
From geographic_location
WHERE Sub_region ='Middle Africa';/*/
/*/SELECT
sub_region,
SUM(land_area) AS Total_land_area
FROM geographic_location
GROUP BY sub_region;/*/
/*/SELECT 
geoloc.country_name,
geoloc.sub_region,
geoloc.land_area,
ROUND((geoloc.land_area/land_per_region.total_land_area)*100) AS Pct_of_region_land
FROM geographic_location AS geoloc
JOIN 
       (SELECT
              sub_region,
              SUM(land_area) AS Total_land_area
        FROM geographic_location
		GROUP BY sub_region) AS land_per_region
ON geoloc.sub_region = land_per_region.Sub_region;/*/
SELECT
country_name,
Est_population_in_millions,
Est_gdp_in_billions
FROM economic_indicators
WHERE 
Pct_unemployment > 5
AND Time_period = 2020;


