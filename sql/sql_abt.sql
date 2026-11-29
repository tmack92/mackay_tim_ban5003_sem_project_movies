select
    m.movieId,
    m.tmdbId,
    m.title,
    m.release_year,
    m.runtime,
    coalesce(m.primary_genre, 'Unknown') as primary_genre,
    coalesce(c.director, 'Missing') as director,
    coalesce(c.top_cast, 'Missing') as top_cast,
    coalesce(k.keywords_list, 'Missing') as keywords_list,
    count(r.rating) as rating_count,
    round(avg(r.rating), 4) as avg_user_rating
from movies m
inner join ratings r on m.movieId = r.movieId
left join credits c on m.tmdbId = c.tmdbId
left join keywords k on m.tmdbId = k.tmdbId
where m.runtime between 60 and 210
group by
    m.movieId, m.tmdbId, m.title, m.release_year,
    m.runtime, m.primary_genre, c.director, c.top_cast, k.keywords_list
having count(r.rating) >= 5
order by m.movieId;

