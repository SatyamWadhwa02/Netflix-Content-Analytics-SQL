USE shows_movies;

-- What were the top 10 movies according to IMDB score?
SELECT
    title,
    type,
    imdb_score
FROM titles
WHERE type = 'MOVIE'
  AND imdb_score >= 8.0
ORDER BY imdb_score DESC
LIMIT 10;

-- What were the top 10 shows according to IMDB score?
SELECT
    title,
    type,
    imdb_score
FROM titles
WHERE type = 'SHOW'
  AND imdb_score >= 8.0
ORDER BY imdb_score DESC
LIMIT 10;

-- What were the bottom 10 movies according to IMDB score?
SELECT
    title,
    type,
    imdb_score
FROM titles
WHERE type = 'MOVIE'
  AND imdb_score IS NOT NULL
ORDER BY imdb_score ASC
LIMIT 10;

-- What were the bottom 10 shows according to IMDB score?
SELECT
    title,
    type,
    imdb_score
FROM titles
WHERE type = 'SHOW'
  AND imdb_score IS NOT NULL
ORDER BY imdb_score ASC
LIMIT 10;

-- What were the average IMDB and TMDB scores for shows and movies?
SELECT
    type,
    ROUND(AVG(imdb_score),2) AS avg_imdb_score,
    ROUND(AVG(tmdb_score),2) AS avg_tmdb_score
FROM titles
GROUP BY type;

-- Count of movies and shows in each decade
SELECT
    CONCAT(FLOOR(release_year / 10) * 10, 's') AS decade,
    COUNT(*) AS movies_shows_count
FROM titles
WHERE release_year >= 1940
GROUP BY FLOOR(release_year / 10)
ORDER BY FLOOR(release_year / 10);

-- What were the average IMDB and TMDB scores for each production country?
SELECT
    production_countries,
    ROUND(AVG(imdb_score),2) AS avg_imdb_score,
    ROUND(AVG(tmdb_score),2) AS avg_tmdb_score
FROM titles
WHERE production_countries IS NOT NULL
GROUP BY production_countries
ORDER BY avg_imdb_score DESC;

-- What were the average IMDB and TMDB scores for each age certification?
SELECT
    age_certification,
    ROUND(AVG(imdb_score),2) AS avg_imdb_score,
    ROUND(AVG(tmdb_score),2) AS avg_tmdb_score
FROM titles
WHERE age_certification IS NOT NULL
GROUP BY age_certification
ORDER BY avg_imdb_score DESC;

-- What were the 5 most common age certifications for movies?
SELECT
    age_certification,
    COUNT(*) AS certification_count
FROM titles
WHERE type = 'MOVIE'
  AND age_certification IS NOT NULL
GROUP BY age_certification
ORDER BY certification_count DESC
LIMIT 5;

-- Who were the top 20 actors that appeared the most in movies/shows?
SELECT
    name AS actor,
    COUNT(*) AS number_of_appearances
FROM credits
WHERE LOWER(role) = 'actor'
GROUP BY name
ORDER BY number_of_appearances DESC
LIMIT 20;

-- Who were the top 20 directors that directed the most movies/shows?
SELECT
    name AS director,
    COUNT(*) AS number_of_appearances
FROM credits
WHERE LOWER(role) = 'director'
GROUP BY name
ORDER BY number_of_appearances DESC
LIMIT 20;

-- Calculating the average runtime of movies and TV shows separately
SELECT
    'Movies' AS content_type,
    ROUND(AVG(runtime),2) AS avg_runtime_min
FROM titles
WHERE type = 'MOVIE'

UNION ALL

SELECT
    'Shows',
    ROUND(AVG(runtime),2)
FROM titles
WHERE type = 'SHOW';

-- Finding the titles and directors of movies released on or after 2010
SELECT
    t.title,
    c.name AS director,
    t.release_year
FROM titles t
JOIN credits c
ON t.id = c.id
WHERE t.type = 'MOVIE'
  AND t.release_year >= 2010
  AND LOWER(c.role) = 'director'
ORDER BY t.release_year DESC;

-- Which shows on Netflix have the most seasons?
SELECT
    title,
    seasons
FROM titles
WHERE type = 'SHOW'
ORDER BY seasons DESC
LIMIT 10;

-- Which genres had the most movies?
SELECT
    genres,
    COUNT(*) AS title_count
FROM titles
WHERE type = 'MOVIE'
GROUP BY genres
ORDER BY title_count DESC
LIMIT 10;

-- Which genres had the most shows?
SELECT
    genres,
    COUNT(*) AS title_count
FROM titles
WHERE type = 'SHOW'
GROUP BY genres
ORDER BY title_count DESC
LIMIT 10;

-- Titles and directors of movies with high IMDB and TMDB popularity
SELECT
    t.title,
    c.name AS director
FROM titles t
JOIN credits c
ON t.id = c.id
WHERE t.type = 'MOVIE'
  AND t.imdb_score > 7.5
  AND t.tmdb_popularity > 80
  AND LOWER(c.role) = 'director';

-- Total number of titles released each year
SELECT
    release_year,
    COUNT(*) AS title_count
FROM titles
GROUP BY release_year
ORDER BY release_year DESC;

-- Actors who starred in the most highly rated movies or shows
SELECT
    c.name AS actor,
    COUNT(*) AS num_highly_rated_titles
FROM credits c
JOIN titles t
ON c.id = t.id
WHERE LOWER(c.role) = 'actor'
  AND t.imdb_score > 8.0
  AND t.tmdb_score > 8.0
GROUP BY c.name
ORDER BY num_highly_rated_titles DESC;

-- Actors/Actresses who played the same character in multiple titles
SELECT
    c.name AS actor_actress,
    c.character,
    COUNT(DISTINCT t.title) AS num_titles
FROM credits c
JOIN titles t
ON c.id = t.id
WHERE LOWER(c.role) IN ('actor','actress')
GROUP BY c.name, c.character
HAVING COUNT(DISTINCT t.title) > 1
ORDER BY num_titles DESC;

-- What were the top 3 most common genres?
SELECT
    genres,
    COUNT(*) AS genre_count
FROM titles
GROUP BY genres
ORDER BY genre_count DESC
LIMIT 3;

-- Average IMDB score by actor/actress
SELECT
    c.name AS actor_actress,
    ROUND(AVG(t.imdb_score),2) AS average_imdb_score
FROM credits c
JOIN titles t
ON c.id = t.id
WHERE LOWER(c.role) IN ('actor','actress')
GROUP BY c.name
ORDER BY average_imdb_score DESC;