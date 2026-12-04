USE final_project;

CREATE TABLE IF NOT EXISTS test_tasks (
    date DATE,
    user_id VARCHAR(64),
    view_adverts INT
);
--------------------------------------------------------------------------------------
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Test_tasks.csv'
INTO TABLE test_tasks
FIELDS TERMINATED BY ';'
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(@date, user_id, @view_adverts)
SET
    date = NULLIF(TRIM(@date), ''),
    view_adverts = NULLIF(TRIM(@view_adverts), '');
--------------------------------------------------------------------------------------    
    SELECT * FROM test_tasks;
  --------------------------------------------------------------------------------------  
  SELECT COUNT(DISTINCT user_id) AS MAU
FROM test_tasks;
--------------------------------------------------------------------------------------
WITH
day1 AS (
    SELECT DISTINCT user_id
    FROM test_tasks
    WHERE date = '2023-11-01'
),
day2_returned AS (
    SELECT DISTINCT t.user_id
    FROM test_tasks t
    JOIN day1 d ON t.user_id = d.user_id
    WHERE t.date = '2023-11-02'
)
SELECT
    (SELECT COUNT(*) FROM day1) AS day1_users,
    (SELECT COUNT(*) FROM day2_returned) AS returned_day2,
    ROUND(
        (SELECT COUNT(*) FROM day2_returned) * 100.0 / (SELECT COUNT(*) FROM day1),
        2
    ) AS retention_pct;
--------------------------------------------------------------------------------------    
    WITH
all_users AS (
    SELECT COUNT(DISTINCT user_id) AS total_cnt
    FROM test_tasks
    WHERE date >= '2023-11-01' AND date < '2023-12-01'
),
converted_users AS (
    SELECT COUNT(DISTINCT user_id) AS conv_cnt
    FROM test_tasks
    WHERE date >= '2023-11-01' AND date < '2023-12-01'
      AND view_adverts > 0
)
SELECT
    a.total_cnt AS all_users,
    c.conv_cnt AS users_with_views,
    ROUND(c.conv_cnt * 100.0 / a.total_cnt, 2) AS conversion_pct
FROM all_users a, converted_users c;
--------------------------------------------------------------------------------------
   
WITH
all_users AS (
    SELECT COUNT(DISTINCT user_id) AS total_cnt
    FROM test_tasks
    WHERE date >= '2023-11-01' AND date < '2023-12-01'
),
converted_users AS (
    SELECT COUNT(DISTINCT user_id) AS conv_cnt
    FROM test_tasks
    WHERE date >= '2023-11-01' AND date < '2023-12-01'
      AND view_adverts > 0
)
SELECT
    a.total_cnt AS all_users,
    c.conv_cnt AS users_with_views,
    ROUND(c.conv_cnt * 100.0 / a.total_cnt, 2) AS conversion_pct
FROM all_users a, converted_users c;   

--------------------------------------------------------------------------------------
SELECT * FROM test_tasks;
      
SELECT SUM(view_adverts)/COUNT(DIStINCT user_id ) as sers FROM test_tasks


   
   