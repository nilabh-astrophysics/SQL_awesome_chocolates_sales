select GeoID, sum(amount)
from sales 
group by GeoID;

select g.geo, sum(amount), avg(amount), sum(boxes)
from sales s 
join geo g on s.geoid = g.GeoID
group by g.Geo;

select pr.category,p.team, sum(boxes), sum(amount)
from sales s
join people p on s.spid = p.spid
join products pr on pr.pid= s.pid
where p.team <> ''
group by pr.category,p.team
order by pr.category,p.team;

select pr.product, sum(amount) as 'Total Amount'
from sales s
join products pr on pr.pid = s.pid
group by product
order by 'Total Amount' desc
limit 10;

