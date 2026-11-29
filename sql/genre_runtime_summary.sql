select
    primary_genre,
    count(*) as movie_count,
    round(avg(runtime), 2) as genre_avg_runtime,
    round(median(runtime), 2) as genre_median_runtime,
    round(avg(avg_user_rating), 4) as genre_avg_rating
from abt
group by primary_genre
order by movie_count desc;
