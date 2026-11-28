# Q.1 Monthly Performance Analysis
Select 
	year(order_date) as Year,
    month(order_date) as Month,
    sum(sales) as Monthly_sales,
    sum(profit) as Monthly_profit
from superstore
group by Year, month
Order by Year, Month;

# Q.2 Growth Rate Calculation 
Select 
	t1.Month,
    t1.Monthly_sales,
    (t1.Monthly_sales - t2.Monthly_sales) / t2.Monthly_sales*100 As Growth_percentage
from 
	(Select month(order_date) as Month,
			sum(Sales) as Monthly_sales
		from superstore 
        group by Month) t1
Join 
	(Select Month(order_date) As Month,
		sum(sales) as Monthly_sales
        from superstore
        group by Month) t2
	on t1.Month = t2.Month +1;

# Q.3 Using Case for Business classification
Select 
	order_id ,
    sales,
    case 
		when sales>1000 then "High value"
        when sales between 500 and 1000 then "Medium value"
        else "Low value"
	end as Order_type
    from superstore;
    
# Q.4 Identify Underforming Regions
Select 
	c.Region, 
    sum(o.profit) as Total_profit
from superstore o
join dim_customers c
	on o.customer_id = c.customer_id
group by c.region 
;
