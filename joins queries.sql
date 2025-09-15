select * from sales;

select * from people;

select s.SaleDate, s.Amount, p.Salesperson, s.SPID, p.spid
from sales s
join people p on p.SPID = s.SPID;

select s.SaleDate, s.Amount, s.pid, pr.product
from sales s
left join products pr on s.pid = pr.pid;

select s.SaleDate, s.Amount, p.salesperson, pr.product, s.spid, p.spid,p.team
from sales s
join people p on p.SPID=s.SPID
join products pr on pr.PID=s.PID
where s.Amount<500
and p.team='Delish';

select s.SaleDate, s.Amount, p.salesperson, pr.product, s.spid, p.spid,p.team
from sales s
join people p on p.SPID=s.SPID
join products pr on pr.PID=s.PID
where s.Amount<500
and p.team='';

select s.SaleDate, s.Amount, p.salesperson, pr.product, s.spid, p.spid,p.team
from sales s
join people p on p.SPID=s.SPID
join products pr on pr.PID=s.PID
join geo g on s.GeoID=g.GeoID
where s.Amount<500
and p.team=''
and g.Geo in ('New Zealand','India')
order by SaleDate;


