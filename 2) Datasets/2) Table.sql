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
