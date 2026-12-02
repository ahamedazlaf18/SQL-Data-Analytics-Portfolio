-- =====================================================================
--  POLE TO PODIUM: FORMULA ONE DATA ANALYSIS
-- =====================================================================


-- ---------------------------------------------------------------------
-- 1) Identify the country which has produced the most F1 drivers.
-- ---------------------------------------------------------------------
SELECT nationality,
       COUNT(*) AS no_of_drivers
FROM drivers
GROUP BY nationality
ORDER BY no_of_drivers DESC
LIMIT 1;


-- ---------------------------------------------------------------------
-- 2) Which country has produced the most no of F1 circuits?
-- ---------------------------------------------------------------------
SELECT country,
       COUNT(*) AS no_of_circuits
FROM circuits
GROUP BY country
ORDER BY no_of_circuits DESC
LIMIT 1;


-- ---------------------------------------------------------------------
-- 3) Which countries have produced exactly 5 constructors?
-- ---------------------------------------------------------------------
SELECT nationality,
       COUNT(*) AS no_of_constructors
FROM constructors
GROUP BY nationality
HAVING COUNT(*) = 5;


-- ---------------------------------------------------------------------
-- 4) List down the no of races that have taken place each year.
-- ---------------------------------------------------------------------
SELECT year,
       COUNT(*) AS no_of_races
FROM races
GROUP BY year
ORDER BY year DESC;


-- ---------------------------------------------------------------------
-- 5) Who is the youngest and oldest F1 driver?
-- ---------------------------------------------------------------------
SELECT MAX(CASE WHEN rn = 1   THEN forename || ' ' || surname END) AS oldest_driver,
       MAX(CASE WHEN rn = cnt THEN forename || ' ' || surname END) AS youngest_driver
FROM (
    SELECT *,
           ROW_NUMBER() OVER (ORDER BY dob) AS rn,
           COUNT(*) OVER () AS cnt
    FROM drivers
) x
WHERE rn = 1 OR rn = cnt;


-- ---------------------------------------------------------------------
-- 6) List down the no of races that have taken place each year and
--    mention which was the first and the last race of each season.
-- ---------------------------------------------------------------------
SELECT DISTINCT
       year,
       FIRST_VALUE(name) OVER (PARTITION BY year ORDER BY date) AS first_race,
       LAST_VALUE(name)  OVER (PARTITION BY year ORDER BY date
                               RANGE BETWEEN UNBOUNDED PRECEDING
                                         AND UNBOUNDED FOLLOWING) AS last_race,
       COUNT(*) OVER (PARTITION BY year) AS no_of_races
FROM races
ORDER BY year DESC;


-- ---------------------------------------------------------------------
-- 7) Which circuit has hosted the most no of races?
--    Display the circuit name, no of races, city and country.
-- ---------------------------------------------------------------------
WITH cte AS (
    SELECT c.name AS circuit_name,
           COUNT(*) AS no_of_races,
           RANK() OVER (ORDER BY COUNT(*) DESC) AS rnk
    FROM races r
    JOIN circuits c ON c.circuitid = r.circuitid
    GROUP BY c.name
)
SELECT cte.circuit_name,
       cte.no_of_races,
       c.location AS city,
       c.country
FROM circuits c
JOIN cte ON cte.circuit_name = c.name
WHERE cte.rnk = 1;


-- ---------------------------------------------------------------------
-- 8) Display the following for 2022 season:
--    year, race_no, circuit name, driver name, driver race position,
--    driver race points, flag to indicate if winner,
--    constructor name, constructor position, constructor points,
--    flag to indicate if constructor is winner,
--    race status of each driver, flag to indicate fastest lap
--    for which driver, total no of pit stops by each driver.
-- ---------------------------------------------------------------------
SELECT r.raceid,
       r.year,
       r.round AS race_no,
       r.name AS circuit_name,
       CONCAT(d.forename, ' ', d.surname) AS driver_name,
       res.position AS driver_position,
       res.points AS driver_points,
       CASE WHEN res.position = 1 THEN 'WINNER' END AS winner_flag,
       c.name AS constructor_name,
       cs.position AS constructor_position,
       cs.points AS constructor_points,
       CASE WHEN cs.position = 1 THEN 'WINNER' END AS cons_winner_flag,
       sts.status,
       CASE WHEN lp.driverid IS NOT NULL THEN 'Faster Lap' END AS fastest_lap_indi,
       pt.no_of_stops
FROM races r
JOIN driver_standings ds       ON ds.raceid = r.raceid
JOIN drivers d                 ON d.driverid = ds.driverid
JOIN constructor_standings cs  ON cs.raceid = r.raceid
JOIN constructors c            ON c.constructorid = cs.constructorid
JOIN results res               ON res.raceid = r.raceid
                              AND res.driverid = ds.driverid
                              AND res.constructorid = cs.constructorid
JOIN status sts                ON sts.statusid = res.statusid
LEFT JOIN (
    SELECT lp.raceid, lp.driverid
    FROM lap_times lp
    JOIN (
        SELECT raceid, MIN(time) AS fastest_lap
        FROM lap_times
        GROUP BY raceid
    ) x ON x.raceid = lp.raceid
       AND x.fastest_lap = lp.time
) lp ON lp.driverid = ds.driverid
    AND lp.raceid = r.raceid
LEFT JOIN (
    SELECT raceid, driverid, COUNT(*) AS no_of_stops
    FROM pit_stops
    GROUP BY raceid, driverid
) pt ON pt.driverid = ds.driverid
    AND pt.raceid = r.raceid
WHERE r.year = 2022
ORDER BY r.year, race_no, driver_position;


-- ---------------------------------------------------------------------
-- 9) List down the names of all F1 champions and the no of times
--    they have won it.
-- ---------------------------------------------------------------------
WITH cte AS (
    SELECT r.year,
           CONCAT(d.forename, ' ', d.surname) AS driver_name,
           SUM(res.points) AS tot_points,
           RANK() OVER (PARTITION BY r.year ORDER BY SUM(res.points) DESC) AS rnk
    FROM races r
    JOIN driver_standings ds ON ds.raceid = r.raceid
    JOIN drivers d           ON d.driverid = ds.driverid
    JOIN results res         ON res.raceid = r.raceid
                            AND res.driverid = ds.driverid
    GROUP BY r.year, res.driverid, CONCAT(d.forename, ' ', d.surname)
),
cte_rnk AS (
    SELECT * FROM cte WHERE rnk = 1
)
SELECT driver_name,
       COUNT(*) AS no_of_championships
FROM cte_rnk
GROUP BY driver_name
ORDER BY no_of_championships DESC;


-- ---------------------------------------------------------------------
-- 10) Who has won the most constructor championships?
-- ---------------------------------------------------------------------
WITH cte AS (
    SELECT r.year,
           c.name AS constructor_name,
           SUM(res.points) AS tot_points,
           RANK() OVER (PARTITION BY r.year ORDER BY SUM(res.points) DESC) AS rnk
    FROM races r
    JOIN constructor_standings cs ON cs.raceid = r.raceid
    JOIN constructors c           ON c.constructorid = cs.constructorid
    JOIN constructor_results res  ON res.raceid = r.raceid
                                 AND res.constructorid = cs.constructorid
    GROUP BY r.year, res.constructorid, c.name
),
cte_rnk AS (
    SELECT * FROM cte WHERE rnk = 1
)
SELECT constructor_name,
       COUNT(*) AS no_of_championships
FROM cte_rnk
GROUP BY constructor_name
ORDER BY no_of_championships DESC;


-- ---------------------------------------------------------------------
-- 11) How many races has India hosted?
-- ---------------------------------------------------------------------
SELECT c.name AS circuit_name,
       c.country,
       COUNT(*) AS no_of_races
FROM races r
JOIN circuits c ON c.circuitid = r.circuitid
WHERE c.country = 'India'
GROUP BY c.name, c.country;


-- ---------------------------------------------------------------------
-- 12) Identify the driver who won the championship or was a runner-up.
--     Also display the team they belonged to.
-- ---------------------------------------------------------------------
WITH cte AS (
    SELECT r.year,
           CONCAT(d.forename, ' ', d.surname) AS driver_name,
           c.name AS constructor_name,
           SUM(res.points) AS tot_points,
           RANK() OVER (PARTITION BY r.year ORDER BY SUM(res.points) DESC) AS rnk
    FROM races r
    JOIN driver_standings ds ON ds.raceid = r.raceid
    JOIN drivers d           ON d.driverid = ds.driverid
    JOIN results res         ON res.raceid = r.raceid
                            AND res.driverid = ds.driverid
    JOIN constructors c      ON c.constructorid = res.constructorid
    WHERE r.year >= 2020
    GROUP BY r.year, res.driverid, CONCAT(d.forename, ' ', d.surname), c.name
)
SELECT year,
       driver_name,
       CASE WHEN rnk = 1 THEN 'Winner' ELSE 'Runner-up' END AS flag
FROM cte
WHERE rnk <= 2;


-- ---------------------------------------------------------------------
-- 13) Display the top 10 drivers with most wins.
-- ---------------------------------------------------------------------
SELECT driver_name,
       race_wins
FROM (
    SELECT r.driverid,
           CONCAT(d.forename, ' ', d.surname) AS driver_name,
           COUNT(*) AS race_wins,
           RANK() OVER (ORDER BY COUNT(*) DESC) AS rnk
    FROM results r
    JOIN drivers d ON d.driverid = r.driverid
    WHERE r.position = 1
    GROUP BY r.driverid, CONCAT(d.forename, ' ', d.surname)
) x
WHERE rnk <= 10
ORDER BY race_wins DESC, driver_name;


-- ---------------------------------------------------------------------
-- 14) Display the top 3 constructors of all time.
-- ---------------------------------------------------------------------
SELECT constructor_name,
       race_wins
FROM (
    SELECT r.constructorid,
           c.name AS constructor_name,
           COUNT(*) AS race_wins,
           RANK() OVER (ORDER BY COUNT(*) DESC) AS rnk
    FROM results r
    JOIN constructors c ON c.constructorid = r.constructorid
    WHERE r.position = 1
    GROUP BY r.constructorid, c.name
) x
WHERE rnk <= 3
ORDER BY race_wins DESC;


-- ---------------------------------------------------------------------
-- 15) Identify the drivers who have won races with multiple teams.
-- ---------------------------------------------------------------------
SELECT driverid,
       driver_name,
       STRING_AGG(constructor_name, ', ') AS teams
FROM (
    SELECT DISTINCT r.driverid,
           CONCAT(d.forename, ' ', d.surname) AS driver_name,
           c.name AS constructor_name
    FROM results r
    JOIN drivers d      ON d.driverid = r.driverid
    JOIN constructors c ON c.constructorid = r.constructorid
    WHERE r.position = 1
) x
GROUP BY driverid, driver_name
HAVING COUNT(*) > 1
ORDER BY driverid, driver_name;


-- ---------------------------------------------------------------------
-- 16) How many drivers have never won any race?
-- ---------------------------------------------------------------------
SELECT d.driverid,
       CONCAT(d.forename, ' ', d.surname) AS driver_name,
       d.nationality
FROM drivers d
WHERE d.driverid NOT IN (
    SELECT DISTINCT driverid
    FROM results
    WHERE position = 1
)
ORDER BY driver_name;


-- ---------------------------------------------------------------------
-- 17) Are there any constructors who never scored a point?
--     If so, mention their name and how many races they participated in.
-- ---------------------------------------------------------------------
SELECT cr.constructorid,
       c.name AS constructor_name,
       SUM(cr.points) AS total_points,
       COUNT(*) AS no_of_races
FROM constructor_results cr
JOIN constructors c ON c.constructorid = cr.constructorid
GROUP BY cr.constructorid, c.name
HAVING SUM(cr.points) = 0
ORDER BY no_of_races DESC, constructor_name;


-- ---------------------------------------------------------------------
-- 18) Mention the drivers who have won more than 50 races.
-- ---------------------------------------------------------------------
SELECT CONCAT(d.forename, ' ', d.surname) AS driver_name,
       COUNT(*) AS race_wins
FROM results r
JOIN drivers d ON d.driverid = r.driverid
WHERE r.position = 1
GROUP BY CONCAT(d.forename, ' ', d.surname)
HAVING COUNT(*) > 50
ORDER BY race_wins DESC, driver_name;


-- ---------------------------------------------------------------------
-- 19) Identify the podium finishers of each race in 2022 season.
-- ---------------------------------------------------------------------
SELECT r.name AS race,
       CONCAT(d.forename, ' ', d.surname) AS driver_name,
       res.position
FROM results res
JOIN races r   ON r.raceid = res.raceid
JOIN drivers d ON d.driverid = res.driverid
WHERE r.year = 2022
  AND res.position <= 3
ORDER BY r.raceid, res.position;


-- ---------------------------------------------------------------------
-- 20) For 2022 season, mention the points structure for each position,
--     i.e. how many points are awarded to each race finished position.
-- ---------------------------------------------------------------------
WITH cte AS (
    SELECT MIN(res.raceid) AS raceid
    FROM races r
    JOIN results res ON res.raceid = r.raceid
    WHERE r.year = 2022
)
SELECT r.position,
       r.points
FROM results r
JOIN cte ON cte.raceid = r.raceid
WHERE r.points > 0;


-- ---------------------------------------------------------------------
-- 21) How many drivers participated in 2022 season?
-- ---------------------------------------------------------------------
SELECT COUNT(DISTINCT driverid) AS no_of_drivers_in_2022
FROM driver_standings
WHERE raceid IN (
    SELECT raceid
    FROM races
    WHERE year = 2022
);


-- ---------------------------------------------------------------------
-- 22) How many races has each of the top 5 constructors won
--     in the last 10 years?
--     (Data ends at the 2022 season, so "last 10 years" is based on
--      the latest season in the data, not the current date.)
-- ---------------------------------------------------------------------
WITH top_5_teams AS (
    SELECT constructorid,
           constructor_name
    FROM (
        SELECT r.constructorid,
               c.name AS constructor_name,
               COUNT(*) AS race_wins,
               RANK() OVER (ORDER BY COUNT(*) DESC) AS rnk
        FROM results r
        JOIN constructors c ON c.constructorid = r.constructorid
        WHERE r.position = 1
        GROUP BY r.constructorid, c.name
    ) x
    WHERE rnk <= 5
)
SELECT t.constructorid,
       t.constructor_name,
       COALESCE(w.wins, 0) AS wins
FROM top_5_teams t
LEFT JOIN (
    SELECT r.constructorid,
           COUNT(*) AS wins
    FROM results r
    JOIN races ra ON ra.raceid = r.raceid
    WHERE r.position = 1
      AND ra.year > (SELECT MAX(year) FROM races) - 10
    GROUP BY r.constructorid
) w ON w.constructorid = t.constructorid
ORDER BY wins DESC;


-- ---------------------------------------------------------------------
-- 23) Display the winners of every sprint so far in F1.
-- ---------------------------------------------------------------------
SELECT r.year,
       r.name,
       CONCAT(d.forename, ' ', d.surname) AS driver_name
FROM sprint_results sr
JOIN drivers d ON d.driverid = sr.driverid
JOIN races r   ON r.raceid = sr.raceid
WHERE sr.position = 1
ORDER BY r.year, r.name;


-- ---------------------------------------------------------------------
-- 24) Find the driver who has the most no of Did Not Qualify
--     during the race.
-- ---------------------------------------------------------------------
SELECT driver_name,
       cnt
FROM (
    SELECT r.driverid,
           CONCAT(d.forename, ' ', d.surname) AS driver_name,
           COUNT(*) AS cnt,
           RANK() OVER (ORDER BY COUNT(*) DESC) AS rnk
    FROM status s
    JOIN results r ON r.statusid = s.statusid
    JOIN drivers d ON d.driverid = r.driverid
    WHERE s.status = 'Did not qualify'
    GROUP BY r.driverid, CONCAT(d.forename, ' ', d.surname)
) x
WHERE rnk = 1;


-- ---------------------------------------------------------------------
-- 25) During the last race of 2022 season, identify the drivers who
--     did not finish the race and the reason for it.
-- ---------------------------------------------------------------------
SELECT CONCAT(d.forename, ' ', d.surname) AS driver_name,
       s.status
FROM results r
JOIN status s  ON s.statusid = r.statusid
JOIN drivers d ON d.driverid = r.driverid
WHERE r.raceid = (SELECT MAX(raceid) FROM races WHERE year = 2022)
  AND r.statusid <> 1;


-- ---------------------------------------------------------------------
-- 26) What is the average lap time for each F1 circuit?
--     Sort based on least lap time.
--     (There may be missing lap time data for some circuits.)
-- ---------------------------------------------------------------------
SELECT cr.circuitid,
       cr.name AS circuit_name,
       cr.location,
       cr.country,
       AVG(lt.time) AS avg_lap_time
FROM circuits cr
LEFT JOIN races r      ON r.circuitid = cr.circuitid
LEFT JOIN lap_times lt ON lt.raceid = r.raceid
GROUP BY cr.circuitid, cr.name, cr.location, cr.country
ORDER BY avg_lap_time;


-- ---------------------------------------------------------------------
-- 27) Who won the drivers championship when India hosted F1
--     for the first time?
-- ---------------------------------------------------------------------
WITH driver_champ_points AS (
    SELECT r.year,
           CONCAT(d.forename, ' ', d.surname) AS driver_name,
           SUM(res.points) AS tot_points,
           RANK() OVER (PARTITION BY r.year ORDER BY SUM(res.points) DESC) AS rnk
    FROM races r
    JOIN driver_standings ds ON ds.raceid = r.raceid
    JOIN drivers d           ON d.driverid = ds.driverid
    JOIN results res         ON res.raceid = r.raceid
                            AND res.driverid = ds.driverid
    WHERE r.year IN (2011, 2012, 2013)
    GROUP BY r.year, res.driverid, CONCAT(d.forename, ' ', d.surname)
),
driver_champ AS (
    SELECT * FROM driver_champ_points WHERE rnk = 1
),
india_first_year AS (
    SELECT MIN(year) AS first_yr
    FROM races
    WHERE circuitid IN (
        SELECT circuitid
        FROM circuits
        WHERE country = 'India'
    )
)
SELECT year,
       driver_name
FROM driver_champ
WHERE year = (SELECT first_yr FROM india_first_year);


-- ---------------------------------------------------------------------
-- 28) Which driver has done the most lap time in F1 history?
-- ---------------------------------------------------------------------
SELECT driver_name,
       total_lap_time
FROM (
    SELECT lt.driverid,
           CONCAT(d.forename, ' ', d.surname) AS driver_name,
           SUM(lt.time) AS total_lap_time,
           RANK() OVER (ORDER BY SUM(lt.time) DESC) AS rnk
    FROM lap_times lt
    JOIN drivers d ON d.driverid = lt.driverid
    GROUP BY lt.driverid, CONCAT(d.forename, ' ', d.surname)
) x
WHERE rnk = 1;


-- ---------------------------------------------------------------------
-- 29) Name the top 3 drivers who have got the most podium finishes
--     in F1 (top 3 race finishes).
-- ---------------------------------------------------------------------
SELECT driver_name,
       no_of_podiums
FROM (
    SELECT r.driverid,
           CONCAT(d.forename, ' ', d.surname) AS driver_name,
           COUNT(*) AS no_of_podiums,
           RANK() OVER (ORDER BY COUNT(*) DESC) AS rnk
    FROM results r
    JOIN drivers d ON d.driverid = r.driverid
    WHERE r.position <= 3
    GROUP BY r.driverid, CONCAT(d.forename, ' ', d.surname)
) x
WHERE rnk <= 3
ORDER BY no_of_podiums DESC;


-- ---------------------------------------------------------------------
-- 30) Which driver has the most pole positions (no 1 in qualifying)?
--     (Data is missing for some race qualifications.)
-- ---------------------------------------------------------------------
SELECT driver_name,
       pole_positions
FROM (
    SELECT q.driverid,
           CONCAT(d.forename, ' ', d.surname) AS driver_name,
           COUNT(*) AS pole_positions,
           RANK() OVER (ORDER BY COUNT(*) DESC) AS rnk
    FROM qualifying q
    JOIN drivers d ON d.driverid = q.driverid
    WHERE q.position = 1
    GROUP BY q.driverid, CONCAT(d.forename, ' ', d.surname)
) x
WHERE rnk = 1;
