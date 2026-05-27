INSERT INTO Access_to_basic_needs(
Region,
Sub_Region,
Country_name,
Time_period,
Pct_managed_drinking_water_services,
Pct_managed_sanitation_services,
Est_population_in_millions,
Est_gdp_in_billions,
Land_area,
Pct_unemployed
)

VALUES
 ('Sub-Saharan Africa','Southern Africa','Namibia',2020,83.67,35.0,2.489098,10.58,823290.0,Null),
 ('Sub-Saharan Africa','Southern Africa','lesotho',2020,76.33,49.67,2.2541,2.23,30360.0,Null),
('Sub-Saharan Africa','Southern Africa','Botswana',2020,89.67,74.33,2.546402,14.93,566730.0,21.02)
;

DELETE FROM united_nations.Access_to_basic needs
WHERE Sub_Region= 'Central asia';
