-- Basic 1: Show the first 10 rows of the table.
SELECT *
FROM zomato_raw
LIMIT 10;
-- Meaning: SELECT * means all columns. LIMIT 10 shows only the first 10 rows.


-- Basic 2: Show only the city, order type and vehicle type for 10 rows.
SELECT city, type_of_order, type_of_vehicle
FROM zomato_raw
LIMIT 10;
-- Meaning: Instead of *, we write the column names we want.


-- Basic 3: How many rows are there in the table?
SELECT COUNT(*) AS total_rows
FROM zomato_raw;
-- Meaning: COUNT(*) counts all the rows.


-- Basic 4: What are the different city values in the data?
SELECT DISTINCT city
FROM zomato_raw;
-- Meaning: DISTINCT shows each value only once, with no repeats.


-- Basic 5: How many orders are Snack orders?
SELECT COUNT(*) AS snack_orders
FROM zomato_raw
WHERE type_of_order LIKE 'Snack%';
-- Meaning: WHERE filters the rows. LIKE 'Snack%' means the value starts with Snack.


-- Q1: How many orders and how many delivery partners are there?
SELECT COUNT(*) AS total_orders,
       COUNT(DISTINCT delivery_person_id) AS delivery_partners
FROM zomato_raw;
-- Meaning: COUNT(*) counts all rows. DISTINCT counts each partner only once.


-- Q2: Which city type gets the most orders?
SELECT city, COUNT(*) AS total_orders
FROM zomato_raw
WHERE city NOT LIKE 'NaN%'
GROUP BY city
ORDER BY total_orders DESC;
-- Meaning: WHERE removes missing values (NaN). GROUP BY gives one row per city.
--          ORDER BY DESC shows the biggest number first.


-- Q3: Which order type is the most popular?
SELECT type_of_order, COUNT(*) AS total_orders
FROM zomato_raw
WHERE type_of_order NOT LIKE 'NaN%'
GROUP BY type_of_order
ORDER BY total_orders DESC;
-- Meaning: Same idea as Q2, but we group by order type (Snack, Meal, Drinks, Buffet).


-- Q4: How many orders happen in each traffic level?
SELECT road_traffic_density, COUNT(*) AS total_orders
FROM zomato_raw
WHERE road_traffic_density NOT LIKE 'NaN%'
GROUP BY road_traffic_density
ORDER BY total_orders DESC;
-- Meaning: Count of orders for Low, Medium, High and Jam traffic.


-- Q5: Which weather conditions have more than 1000 orders?
SELECT weather_conditions, COUNT(*) AS total_orders
FROM zomato_raw
WHERE weather_conditions NOT LIKE 'NaN%'
GROUP BY weather_conditions
HAVING COUNT(*) > 1000
ORDER BY total_orders DESC;
-- Meaning: HAVING filters the groups after counting. Only weather types with
--          more than 1000 orders are shown.


-- Q6: In each city, how many orders happen on festival days?
SELECT city, COUNT(*) AS festival_orders
FROM zomato_raw
WHERE festival LIKE 'Yes%' AND city NOT LIKE 'NaN%'
GROUP BY city
ORDER BY festival_orders DESC;
-- Meaning: LIKE 'Yes%' means the value starts with Yes. AND means both conditions
--          must be true.


-- Q7: Which vehicle types deliver Snack or Drinks orders?
SELECT type_of_vehicle, type_of_order, COUNT(*) AS total_orders
FROM zomato_raw
WHERE (type_of_order LIKE 'Snack%' OR type_of_order LIKE 'Drinks%')
  AND type_of_vehicle NOT LIKE 'NaN%'
GROUP BY type_of_vehicle, type_of_order
ORDER BY total_orders DESC;
-- Meaning: OR means either one can be true. The brackets keep the OR together.


-- Q8: How many orders are delivered by motorcycle and how many by other vehicles?
SELECT CASE WHEN type_of_vehicle LIKE 'motorcycle%' THEN 'Motorcycle'
            ELSE 'Other vehicle' END AS vehicle_group,
       COUNT(*) AS total_orders
FROM zomato_raw
WHERE type_of_vehicle NOT LIKE 'NaN%'
GROUP BY vehicle_group
ORDER BY total_orders DESC;
-- Meaning: CASE WHEN works like IF. If the vehicle is a motorcycle, call it
--          'Motorcycle', otherwise call it 'Other vehicle'.


-- Q9: In each city, how many risky orders are there? (heavy traffic and bad weather)
SELECT city, COUNT(*) AS risky_orders
FROM zomato_raw
WHERE (road_traffic_density LIKE 'High%' OR road_traffic_density LIKE 'Jam%')
  AND (weather_conditions LIKE '%Fog%' OR weather_conditions LIKE '%Stormy%'
       OR weather_conditions LIKE '%Sandstorm%')
  AND city NOT LIKE 'NaN%'
GROUP BY city
ORDER BY risky_orders DESC;
-- Meaning: Risky = (High or Jam traffic) AND (Fog or Stormy or Sandstorm weather).


-- Q10: Who are the top 5 delivery partners by number of deliveries?
SELECT delivery_person_id, COUNT(*) AS total_deliveries
FROM zomato_raw
GROUP BY delivery_person_id
ORDER BY total_deliveries DESC
LIMIT 5;
-- Meaning: LIMIT 5 shows only the first 5 rows.