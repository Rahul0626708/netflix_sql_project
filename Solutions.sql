
CREATE TABLE netflix
(
 show_id VARCHAR(6),
 type	VARCHAR(10),
 title	VARCHAR(150),
 director	VARCHAR(208),
 casts	 VARCHAR(1000),
 country	VARCHAR(150),
 date_added	VARCHAR(50),
 release_year	INT,
 rating	    VARCHAR(10),
 duration	VARCHAR(15),
 listed_in	VARCHAR(100),
 description VARCHAR(250)

);
SELECT * FROM netflix;

SELECT
     COUNT(*) as total_content
FROM netflix;

SELECT
      DISTINCT type
FROM netflix;

SELECT * FROM netflix

SELECT
     type,
	 COUNT(*) total_content
FROM netflix
GROUP BY type

SELECT
      type,
	  rating
FROM	  
(	  	  
SELECT
     type, 
	 rating,
	COUNT(*),
	RANK() OVER(PARTITION by type ORDER BY COUNT(*) DESC) as ranking
FROM netflix
GROUP BY 1, 2
) as t1
WHERE 
     ranking = 1

SELECT * FROM netflix
WHERE
     type = 'Movie'
	 AND
	 release_year = 2020

SELECT  
      country,
	  COUNT(show_id) as total_content
FROM netflix
GROUP BY 1

SELECT
      UNNEST(STRING_TO_ARRAY(country,','))as new_country,
	  COUNT(show_id) as total_content
FROM netflix
GROUP BY 1
order BY 2 DESC
LIMIT 5

SELECT * FROM netflix
WHERE
     Type = 'Movie'
	 AND
	 duration = (SELECT MAX(duration)FROM netflix)

SELECT * FROM netflix
WHERE director ILIKE  '%Rajiv Chilaka%'

SELECT 
     *
FROM netflix
WHERE 
     type = 'TV Show'
	 AND
     SPLIT_PART(duration,' ', 1):: numeric > 5 
	 
SELECT
      SPLIT_PART('Apple Banana cherry', ' ', 1)

SELECT 
	  UNNEST(STRING_TO_ARRAY(listed_in, ',')) as genre,
	  COUNT(show_id) as total_content
FROM netflix
Group BY 1

SELECT 
      EXTRACT(YEAR FROM TO_DATE(date_added,'Month DD, YYYY')) as year,
	  COUNT(*)
FROM netflix
WHERE country = 'India'
GROUP BY 1

SELECT * FROM netflix
WHERE
     listed_in ILIKE '%documentaries%'

SELECT * FROM netflix
WHERE
     director IS NULL

SELECT * FROM netflix
WHERE
     casts ILIKE '%Hrithik Roshan%'
	 AND
	 release_year > EXTRACT(YEAR FROM CURRENT_DATE) - 10 

SELECT
*,
      CASE
	  WHEN description ILIKE '%kill%' OR
	       description ILIKE '%violence%' THEN ' BAD_Content'
		   ELSE 'Good Content'
		END category   
FROM netflix	  
	  
WHERE
     description LIKE '%kill%' 
	 OR
	 description ILIKE '%violence%'
	 
	 




	 
	 
	 
	 
	  
	  
	  
	  