select 
a.name, group_concat(m.title separator " | ") as Movies,
count(m.title) as Movies_Count
from movies m
join movie_actor ma on ma.movie_id=m.movie_id
join actors a on a.actor_id=ma.actor_id
group by a.actor_id 
order by movies_count Desc