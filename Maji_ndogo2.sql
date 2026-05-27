/*SELECT*
FROM global_water_access;/*/
/*/SELECT DISTINCT
assigned_employee_id,
COUNT(visit_count)
FROM visits
GROUP BY assigned_employee_id;/*/
/*SELECT employee_name,assigned_employee_id
FROM employee
WHERE assigned_employee_id IN (20,22,44);/*/

SELECT
count(province_name),(town_name) AS ref_name,
province_name,
town_name
 FROM employee
 GROUP BY province_name,
town_name;
 
