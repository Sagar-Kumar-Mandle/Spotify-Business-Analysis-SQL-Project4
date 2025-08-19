# Spotify Business Analysis - SQL

## 📌Table of Contents
- [Overview](#overview)
- [Objective](#objective)
- [Dataset](#dataset)
- [Project Structure](#project-structure)
- [SQL Database](#sql-database)
    - [Database Schema](#database-schema)
    - [Data Analysis](#data-analysis)
- [Tools & Technologies](#tools--technologies)
- [How to Run This Project](#how-to-run-this-project)
- [Next Steps](#next-steps)
- [Author & Contact](#author--contact)

---

## Overview
<p align="justify">
This project focuses on analyzing a Spotify dataset that contains information about tracks, albums, and artists. The goal is not only to gain hands-on experience with SQL but also to uncover interesting patterns and insights from the dataset, such as popular artists and track features. This project allows me to connect what I am learning about databases to a real-world dataset, making the practice more engaging.
</p>

---

## Objective
1. Database Creation - Create a database and table for the datasets. Insert data from the CSV file into the SQL database.
2. Business Analysis - Use a SQL tool to derive insights from data and solve specific business-related questions.

--- 

## Dataset

The data used in this project is sourced from a publicly available Netflix dataset on Kaggle.

- **Dataset Link:** [Spotify Dataset](https://www.kaggle.com/datasets/sanjanchaudhari/spotify-dataset/data)

---

## Project Structure
```
Spotify-Business-Analysis-SQL-Project4/
│
├── 1) CSV File /           #CSV Data
│      └── Spotify Data Analysis.csv
│
├── 2) Datasets /           #Database
│       ├── 1) Database.sql
│       └── 2) Table.sql      
│
├── Questions.sql           
├── README.md
├── Spotify_Data_SQL_Analysis.sql
│

```

---

## SQL Database

### Database Schema
- Database Creation

```sql
CREATE DATABASE spotify_data;
```

- Table Creation

```sql
DROP TABLE IF EXISTS spotify;

CREATE TABLE IF NOT EXISTS spotify(
	artist 				TEXT,
	track 				TEXT,
	album 				TEXT,
	album_type 			VARCHAR(16),
	danceability 		NUMERIC,
	energy 				NUMERIC,
	loudness 			NUMERIC,
    speechiness 		NUMERIC,
    acousticness 		NUMERIC,
    instrumentalness 	NUMERIC,
    liveness 			NUMERIC,
    valence 			NUMERIC,
    tempo 				NUMERIC,
    duration_min 		NUMERIC,
    title 				TEXT,
    channel 			TEXT,
    views 				BIGINT,
    likes 				BIGINT,
    comments 			BIGINT,
    licensed 			BOOLEAN,
    official_video 		BOOLEAN,
    stream 				BIGINT,
    energy_liveness 	NUMERIC,
    most_played_on      VARCHAR(8)
);

COPY spotify(artist,track,album,album_type,danceability,energy,loudness,speechiness,acousticness,instrumentalness,liveness,valence,tempo,duration_min,title,channel,views,likes,comments,licensed,official_video,stream,energy_liveness,most_played_on)
FROM 'D:\VCE\Sagar BCC\1) GIT HUB\2) SQL\1) Data Analysis Portifolio\4) Spotify Data Analysis\1) CSV Files\Spotify Data Analysis.csv'
DELIMITER','
HEADER CSV

SELECT * FROM spotify;
```

### Data Analysis

1. **Retrieve the names of all tracks that have more than 1 billion streams.**

```sql
SELECT
	*
FROM spotify
WHERE stream > 1000000000;
```

2. **List all albums along with their respective artists.**

```sql
SELECT
	DISTINCT
		artist,
		album
FROM spotify
ORDER BY 1 ASC, 2 ASC;
```

3. **Get the total number of comments for tracks where `licensed = TRUE`.**

```sql
SELECT
	SUM (comments) AS total_comment
FROM spotify
WHERE licensed IN ('true');
```

4. **Find all tracks that belong to the album type `single`.**

```sql
SELECT
	*
FROM spotify
WHERE album_type IN ('single');
```

5. **Count the total number of tracks by each artist..**

```sql
SELECT
	artist,
	COUNT(track) AS total_track
FROM spotify
GROUP BY 1
ORDER BY 2 DESC, 1 ASC;
```

6. **Calculate the average danceability of tracks in each album.**

```sql
SELECT
	album,
	ROUND(AVG(danceability),2) AS average_danceability
FROM spotify
GROUP BY 1
ORDER BY 2 DESC;
```

7. **Find the top 5 tracks with the highest energy values.**

```sql
SELECT
	track,
	MAX(energy) AS max_energy
FROM spotify
GROUP BY 1
ORDER BY 2 DESC, 1 ASC
LIMIT 5;
```

8. **List all tracks along with their views and likes where `official_video = TRUE`.**

```sql
SELECT
	track,
	SUM(views) AS total_views,
	SUM(likes) AS total_likes
FROM spotify
WHERE official_video IN ('true')
GROUP BY 1
ORDER BY 2 DESC;
```

9. **For each album, calculate the total views of all associated tracks.**

```sql
SELECT
	album,
	track,
	SUM(views) AS total_views
FROM spotify
GROUP BY 1,2
ORDER BY 3 DESC;
```

10. **Retrieve the track names that have been streamed on Spotify more than YouTube.**

```sql
WITH CTE AS
(
SELECT
	track,
	SUM(CASE WHEN most_played_on='Spotify' THEN 1 ELSE 0 END) AS spotify,
	SUM(CASE WHEN most_played_on='Youtube' THEN 1 ELSE 0 END) AS yt
FROM spotify
GROUP BY 1
)
SELECT 
	track
FROM CTE
WHERE spotify > yt;
```

11. **Find the top 3 most-viewed tracks for each artist using window functions.**

```sql
WITH CTE AS
(
SELECT
	artist,
	track,
	views,
	DENSE_RANK() OVER (PARTITION BY artist ORDER BY views DESC) AS rno
FROM spotify
)
SELECT
	artist,
	track,
	views
FROM CTE
WHERE rno <=3;
```

12. **Write a query to find tracks where the liveness score is above the average.**

```sql
SELECT
	track,
	liveness
FROM spotify
WHERE liveness > (SELECT ROUND(AVG(liveness),2) FROM spotify);
```

13. **Use a WITH clause to calculate the difference between the highest and lowest energy values for tracks in each album.**

```sql
WITH CTE AS
(
SELECT
	album,
	MAX(energy) AS max,
	MIN(energy) AS min
FROM spotify
GROUP BY 1
)
SELECT
	album,
	ROUND(max - MIN,2) AS differences
FROM CTE;
```

14. **Find tracks where the energy-to-liveness ratio is greater than 1.2.**

```sql
SELECT 
	track,
	ROUND(energy_liveness,2) AS energy_liveness
FROM spotify
WHERE energy_liveness > 1.2
ORDER BY 2 DESC;
```

15. **Calculate the cumulative sum of likes for tracks ordered by the number of views, using window functions.**

```sql
WITH CTE AS
(
SELECT
	track,
	SUM(likes) AS total_likes,
	SUM(views) AS total_views
FROM spotify
GROUP BY 1
HAVING SUM(views) !=0
)
SELECT
	*,
	SUM(total_likes) OVER (ORDER BY track ) AS cumulative_like,
	SUM(total_views) OVER (ORDER BY track ) AS cumulative_view
FROM CTE
```

---

## Tools & Technologies

- Database: Local Database
- SQL Queries: DDL, DML, Aggregations, and Window Functions.
- Tools 
    - DBMS: PostGres SQL
    - SQL Editor: pgAdmin4

---

## How to run this project

- Install a Postgres SQL.
- Create a Database Schema and tables using the relational structure.
- Insert CSV data into the Database.
- Use SQL queries to solve the provided tasks.

---

## Next Steps
- Visualize the Results: Import your query outputs into tools like Tableau or Power BI to build interactive dashboards.
- Grow the Dataset: Add more sample records to the database.

---

## Author & Contact

**Sagar Kumar Mandle**   
📧 Email: sagarmandle11135@gmail.com 

🔗 [LinkedIn](https://www.linkedin.com/in/sagar-kumar-mandle-7086ba366/)