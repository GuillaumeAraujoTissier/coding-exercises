-- Exercise: Spotify Streaming History
-- Link: https://datalemur.com/questions/spotify-streaming-history


with listens AS (
  SELECT 
  sw.user_id
  ,sw.song_id
  ,COUNT(sw.listen_time) as song_plays
  FROM songs_weekly sw
  WHERE listen_time::date  <= '08/04/2022'
  GROUP by user_id, song_id

  UNION ALL
  
  SELECT 
  sh.user_id
  ,sh.song_id
  ,sh.song_plays
  FROM songs_history sh
)

SELECT 
user_id
,song_id
,SUM(song_plays) AS song_plays 
FROM listens
GROUP BY user_id, song_id
ORDER BY song_plays DESC
;
