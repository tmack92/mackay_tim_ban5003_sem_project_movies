select
    count(*) as total_rows,
    count(distinct movieId) as distinct_movie_ids,
    count(distinct tmdbId) as distinct_tmdb_ids,
    round(avg(runtime), 2) as mean_runtime,
    round(avg(avg_user_rating), 4) as mean_user_rating
from read_csv('outputs/movies_final_abt.csv');
