desc sales;
select * from sales;
select SaleDate, Amount, Customers from sales;
select Amount, Customers, GeoID from sales;
select SaleDate, Amount, Boxes, Amount/Boxes as 'Amount per box' from sales; 
select * from sales
where amount>10000;

select * from sales
where amount>10000
order by Amount desc;

select * from sales
where GeoID ='G1'
order by pid, amount desc;

select * from sales
where amount>10000 and SaleDate>= "2022-01-01";

select Amount, SaleDate from sales
where amount>10000 and year(SaleDate)=2022
order by Amount desc;

select * from sales 
where boxes between 0 and 50;

select SaleDate, Amount, Boxes, weekday(Saledate) as 'Day of Week' from sales
where weekday(SaleDate) = 4; 
select * from people;
select * from people 
where team = 'Delish' or team = 'Jucies';
select * from people
where team in ('Delish','Jucies');
select * from people
where Salesperson like 'B%';
select * from people
where Salesperson like '%B%';

select * from sales;
select 	SaleDate, Amount,
		case 	when amount < 1000 then 'Under 1k'
				when amount < 5000 then 'Under 5k'
                when amount < 10000 then 'Under 10k'
			else '10k or more'
		end as 'Amount category'
from sales;
                





