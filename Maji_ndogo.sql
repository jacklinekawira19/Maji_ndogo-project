USE md_water_services;
/*/*SELECT
CONCAT(
LOWER(REPLACE(employee_name,'','.')),'ndogowater.gov') AS new_email
FROM employee
SET SQL_SAFE_UPDATES =0;
UPDATE employee
SET email= CONCAT(
LOWER(REPLACE(employee_name,'','.')),'ndogowater.gov');
email
FROM employee;
SELECT
Phone_number,
TRIM(LENGTH(phone_number)-1)
FROM EMPLOYEE;
UPDATE EMPLOYEE
SET phone_number =TRIM(LENGTH(phone_number)-1)
SELECT town_name,
COUNT(*)
FROM employee
GROUP BY town_name;
SELECT *
FROM visits;
SELECT DISTINCT
assigned_employee_id,
COUNT(visit_count)
FROM visits
GROUP BY assigned_employee_id;/*/
/*/SELECT DISTINCT
assigned_employee_id,
employee_name,
phone_number,
email,
address,
province_name ,
town_name 
FROM employee;/*/
/*/SELECT 
location_id,
address, 
province_name,
town_name,
location_type
FROM location;/*/
/*/SELECT DISTINCT
COUNT(province_name)AS records_per_town,
province_name,
town_name
FROM location
GROUP BY province_name,town_name
ORDER BY Province_name ASC,records_per_town DESC;/*/
/*/SELECT
COUNT(location_type) AS num_of_sources,
location_type
FROM location
GROUP BY location_type;/*/
/*/select distinct
type_of_water_source,
ROUND(AVG(number_of_people_served),0) AS Avg_no_of_people_served
FROM water_source
GROUP BY type_of_water_source;/*/
/*select type_of_water_source,
ROUND(SUM(number_of_people_served)/27628100*100) AS Population_served
from water_source
group by type_of_water_source
order by Population_served desc;/*/
/*/select type_of_water_source,
SUM(number_of_people_served) AS Population_served,
RANK() OVER (ORDER BY SUM(number_of_people_served) DESC) AS Rank_popolation_served
from water_source
group by type_of_water_source
order by Population_served desc;/*/
/*SELECT
source_id, 
type_of_water_source,
number_of_people_served,
DENSE_RANK() OVER (PARTITION BY type_of_water_source ORDER BY number_of_people_served DESC ) AS priority_rank
FROM water_source
--ORDER BY priority_rank;/*/
/*/SELECT
DATEDIFF(MAX(time_of_record),MIN(time_of_record))
FROM visits;/*/
/*/SELECT 
ROUND(AVG(Nullif(time_in_queue,0))) AS Avg_in_time_queue
FROM VISITS/*/
/*/SELECT
dayname(time_of_record) AS Day_of_week,
ROUND(AVG(Nullif(time_in_queue,0))) AS Avg_in_time_queue
FROM Visits
GROUP BY Day_of_week;/*/
/*/SELECT
TIME_FORMAT(TIME(time_of_record),"%H:00") AS hours_of_the_day,
ROUND(AVG(Nullif(time_in_queue,0))) AS Avg_in_time_queue
FROM visits
GROUP BY hours_of_the_day;/*/

/*SELECT
TIME_FORMAT(TIME(time_of_record), '%H:00') AS hour_of_day,
DAYNAME(time_of_record),
CASE
WHEN DAYNAME(time_of_record) = 'Sunday' THEN time_in_queue
ELSE NULL
END AS Sunday
FROM
visits
WHERE
 time_in_queue != 0;/*/

/*/SELECT
TIME_FORMAT(TIME(time_of_record), '%H:00') AS hour_of_day,
-- Sunday
ROUND(AVG(
CASE
WHEN DAYNAME(time_of_record) = 'Sunday' THEN time_in_queue
ELSE NULL
END
),0) AS Sunday,
-- Monday
ROUND(AVG(
CASE
WHEN DAYNAME(time_of_record) = 'Monday' THEN time_in_queue
ELSE NULL
END
),0) AS Monday
-- Tuesday
-- Wednesday
FROM
visits
WHERE
time_in_queue != 0 -- this excludes other sources with 0 queue times
GROUP BY
hour_of_day
ORDER BY
hour_of_day;/*/


/*/SELECT
auditor_report.location_id AS auditor_loc,
auditor_report.true_water_source_score,
visits.location_id AS visits_loc,
visits.record_id,
water_quality.subjective_quality_score
FROM
auditor_report
JOIN
visits
ON auditor_report.location_id= visits.location_id
JOIN 
water_quality
ON
subjective_quality_score;/*/


/*/SELECT
auditor_report.location_id AS auditor_loc,
auditor_report.true_water_source_score AS auditor_score,
visits.record_id,
water_quality.subjective_quality_score AS Surveyors_score
FROM
auditor_report
JOIN
visits
ON auditor_report.location_id= visits.location_id
JOIN 
water_quality
ON
subjective_quality_score
limit 10000;/*/


