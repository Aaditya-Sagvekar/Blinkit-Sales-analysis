select * from blinkit_data

select count(*) from blinkit_data

update blinkit_data 
set Item_Fat_Content=
case
when Item_Fat_Content IN ('LF','low fat') then 'Low Fat'
when Item_Fat_Content IN ('reg','Reguar') then 'Regular'
else Item_Fat_Content
end

select * from blinkit_data

select Distinct(Item_Fat_Content) from blinkit_data

select CAST(SUM(Sales)/1000000 as DECIMAL (10,2))TotalSales 
from blinkit_data
where Outlet_Establishment_Year=2022

select cast(avg(sales) as decimal(10,0)) as Average_Sales 
from blinkit_data
where Outlet_Establishment_Year=2022

select cast(avg(Rating) as decimal(10,2)) as avg_rating from blinkit_data  
where Item_Fat_Content='Low Fat'

select Item_Fat_Content,
	concat(cast(SUM(Sales)/1000 as decimal(10,2)),'K')as Total_Sales_Thousand,
	cast(avg(Rating) as decimal(10,2)) as avg_rating,
	count(*) as No_of_items,
	cast(avg(sales) as decimal(10,1)) as Average_Sales 
from blinkit_data
group by Item_Fat_Content 
order by Total_Sales_Thousand 

select Outlet_Establishment_Year,
	cast(SUM(Sales)as decimal(10,2)) as Total_Sales
from blinkit_data
group by Outlet_Establishment_Year
order by Outlet_Establishment_Year asc

Select 
	Outlet_Size,
	CAST(SUM(Sales) as decimal(10,2)) as Total_Sales,
	CAST((SUM(Sales) * 100.0 / SUM(SUM(Sales)) Over()) as decimal(10,2)) as sales_percentage
from blinkit_data
group by Outlet_Size
order by Total_Sales desc; 

select Outlet_Type,
	cast(SUM(Sales)as decimal(10,2)) as Total_Sales,
	CAST((SUM(Sales) * 100.0 / SUM(SUM(Sales)) Over()) as decimal(10,2)) as sales_percentage,
	cast(AVG(Sales) as decimal (10,1))as Avg_sales,
	count(*) as no_of_items,
	cast(avg(rating) as decimal (10,2)) as avg_rating

from blinkit_data
group by Outlet_Type
order by Total_Sales desc




