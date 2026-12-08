create database netflix_project;
use netflix_project;

select * from netflix_cleaned;

SHOW DATABASES;
USE netflix_project;


SHOW TABLES;
DESCRIBE netflix_cleaned;  #check its columns

SELECT *
FROM netflix_cleaned
LIMIT 10;

-- How many movies and Tv shows ?__________________________________________________
SELECT type,
COUNT(*) AS total_count
from netflix_cleaned
GROUP BY type;

-- country and how many there total_titles?_____________________________________________
select country,
count(*) as total_titles
from netflix_cleaned
GROUP BY country;

-- Find how many Movies and TV Shows were added to Netflix each year___________________________  
SELECT
    year_added,
    COUNT(*) AS total_titles
FROM netflix_cleaned
WHERE year_added -- IS NOT NULL
GROUP BY year_added
ORDER BY year_added;

SELECT
    year_added,
    SUM(CASE WHEN type = 'Movie' THEN 1 ELSE 0 END) AS total_movies,
    SUM(CASE WHEN type = 'TV Show' THEN 1 ELSE 0 END) AS total_tv_shows,
    COUNT(*) AS total_titles
FROM netflix_cleaned
WHERE year_added -- IS NOT NULL
GROUP BY year_added
ORDER BY year_added;


-- Find the Most Common Genres.______________________________________

SELECT
    listed_in,
    COUNT(*) AS total_titles
FROM netflix_cleaned
GROUP BY listed_in
ORDER BY total_titles DESC;

-- Count Ratings by Category_____________________________

SELECT
    COALESCE(rating, 'Unknown') AS rating_category,
    COUNT(*) AS total_titles
FROM netflix_cleaned
GROUP BY rating_category
ORDER BY total_titles DESC;

-- Find the longest movies_________________________________

SELECT title, duration
FROM netflix_cleaned
WHERE type = 'Movie'
ORDER BY CAST(REPLACE(duration, ' min', '') AS UNSIGNED) DESC
LIMIT 10;

-- Count content by director_____________________________________________

SELECT
    director,
    COUNT(*) AS total_titles
FROM netflix_cleaned
GROUP BY director
ORDER BY total_titles DESC
LIMIT 10;

-- Rank countries by content production_______________________________________

SELECT
    country,
    COUNT(*) AS total_titles,
    RANK() OVER (ORDER BY COUNT(*) DESC) AS country_rank
FROM netflix_cleaned
GROUP BY country
ORDER BY total_titles DESC;


-- Calculate average movie duration____________________________________--

SELECT
    AVG(CAST(REPLACE(duration, ' min', '') AS UNSIGNED)) AS average_duration
FROM netflix_cleaned
WHERE type = 'Movie'
  AND duration LIKE '% min';






