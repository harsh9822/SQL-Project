with cte1 as (
seLECT 
c.customer, c.region,
round(sum(net_sales)/1000000,2) as net_sales_mln
FROM net_sales s
JOIN dim_customer c ON s.customer_code=c.customer_code
where s.fiscal_year=2021
group by c.customer, c.region)
select 
*, round(net_sales_mln*100/sum(net_sales_mln) over (),2) as pct
 from cte1
order by net_sales_mln desc


