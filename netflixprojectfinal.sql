create database netflixsql;
use netflixsql;


SELECT COUNT(*) FROM netflix;

SELECT 
    *
FROM
    netflix;
    -- ---------------------------------------------------------
-- . Total Titles on Netflix----------------
SELECT 
    COUNT(title)
FROM
    netflix;

-- . Movies vs TV Shows Count

SELECT 
    type, COUNT(*)
FROM
    netflix
GROUP BY type;

-- . Titles Added Each Year
SELECT 
    year_Added, COUNT(title) AS TitleAddedEchYr
FROM
    netflix
GROUP BY year_added;
 
-- . Year with Highest Content Addition
SELECT 
    year_Added, COUNT(title) AS yrwithhighestcontent
FROM
    netflix
GROUP BY year_added
ORDER BY COUNT(title) DESC
LIMIT 1;

-- 🔹 . Top 10 Genres on Netflix
SELECT 
    primary_genre, COUNT(*) AS Top10Genre
FROM
    netflix
GROUP BY primary_genre
ORDER BY COUNT(*) DESC
LIMIT 10;

-- . Top 10 Countries by Total Content
SELECT 
    country, COUNT(show_id) AS Top10CountryContent
FROM
    netflix
    where country <> 'Not available'
GROUP BY country
ORDER BY COUNT(show_id) DESC
LIMIT 10;

-- . Top 5 Countries for Movies Only
SELECT 
    country, COUNT(Type) AS Top5CountryforMovie
FROM
    netflix
WHERE
    type = 'Movie' and Country <> 'Not Available'
GROUP BY country
ORDER BY COUNT(type) DESC
LIMIT 5;

-- . Rating Distribution (All Content)
SELECT 
    rating, COUNT(*) AS ttl_titles
FROM
    netflix
GROUP BY rating
ORDER BY ttl_titles DESC;

-- . Rating Distribution for Movies vs TV Shows
SELECT 
    type, rating, COUNT(*) AS ttl_titles
FROM
    netflix
GROUP BY type , rating
ORDER BY ttl_titles DESC;

-- . Average Movie Duration (in minutes)
SELECT 
    type, ROUND(AVG(duration_value), 2) AS AvgMovieTime
FROM
    netflix
WHERE
    type = 'Movie' AND Duration_unit = 'min'
GROUP BY type;

-- . TV Shows with More Than 3 Seasons
SELECT 
    title, duration_value AS seasons
FROM
    netflix
WHERE
    type = 'TV Show'
        AND duration_unit = 'seasons'
        AND duration_value > 3
ORDER BY seasons DESC;

-- . Content Growth Trend (Year-wise Movies vs TV Shows)
SELECT 
    year_added, type, COUNT(*) AS total_titles
FROM
    netflix
GROUP BY year_added , type
ORDER BY year_added , total_titles DESC;

-- . Top 5 Directors with Most Titles
SELECT 
    director, COUNT(title) AS TitlesCount
FROM
    netflix
WHERE
    director <> 'UnknownDirector'
GROUP BY director
ORDER BY COUNT(title) DESC
LIMIT 5;

-- . Movies Released After 2015 with Rating 'TV-MA'

SELECT 
    type AS Movies, TITLE, RELEASE_YEAR
FROM
    netflix
WHERE
    type = 'Movie' AND RELEASE_YEAR > 2015
        AND Rating = 'TV-MA'
ORDER BY RELEASE_YEAR;

-- . Most Popular Genre in Recent Years (After 2018)
SELECT 
    primary_genre, COUNT(*) AS total_titles
FROM
    netflix
WHERE
    year_added > 2018
GROUP BY primary_genre
ORDER BY total_titles DESC
LIMIT 1;


-- . Month with Highest Content Addition
SELECT 
    month_added, COUNT(*) AS total_titles
FROM
    netflix
GROUP BY month_added
ORDER BY total_titles DESC
LIMIT 1;


-- . Country-wise Rating Analysis

SELECT 
    country, rating, COUNT(*) AS total_titles
FROM
    netflix
GROUP BY country , rating
ORDER BY country , total_titles DESC;

--  Longest Movies on Netflix
SELECT 
    title, duration_value AS duration_minutes
FROM
    netflix
WHERE
    type = 'Movie' AND duration_unit = 'min'
ORDER BY duration_value DESC
LIMIT 10;

-- ----------------------

 
 
 
 
 
 
 
 
  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 